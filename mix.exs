defmodule AwsSignUrl.Mixfile do
  use Mix.Project

  def project do
    [app: :aws_sign_url,
     version: "0.2.0",
     elixir: "~> 1.16",
     deps: deps(),
     description: "Provides a function to sign Amazon REST API request URLs",
     package: package(),
    ]
  end

  def application do
    [extra_applications: [:crypto]]
  end

  def deps do
    [{:ex_doc, "~> 0.40", only: :dev, runtime: false}]
  end

  def package do
    [ name: :aws_sign_url,
      files: ["lib", "mix.exs", "README.md", "CHANGELOG.md"],
      maintainers: ["Nithin Bekal"],
      licenses: ["MIT"],
      links: %{"Github" => "https://github.com/nithinbekal/aws-sign-url"},
    ]
  end
end
