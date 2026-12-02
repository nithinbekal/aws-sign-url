defmodule AwsSignUrlTest do
  use ExUnit.Case
  test "signs the query and keeps fragments after the signature" do
    signed = AwsSignUrl.call("https://example.com/onca/xml?foo=a+b#section", "test-key")
    uri = URI.parse(signed)
    [query, signature] = String.split(uri.query, "&Signature=", parts: 2)

    assert uri.fragment == "section"
    assert query =~ "foo=a%20b"

    expected = :crypto.mac(:hmac, :sha256, "test-key", "GET\nexample.com\n/onca/xml\n#{query}")
    assert URI.decode_www_form(signature) == Base.encode64(expected)
  end

  test "adds a timestamp and signature to a URL without a query" do
    signed = AwsSignUrl.call("https://example.com/onca/xml", "test-key")
    params = signed |> URI.parse() |> Map.fetch!(:query) |> URI.decode_query()

    assert {:ok, _, 0} = DateTime.from_iso8601(params["Timestamp"])
    assert is_binary(params["Signature"])
  end
end
