From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.05] github-runner: 2.317.0 -> 2.319.1
Date: Tue, 20 Aug 2024 17:07:20 +0000
Message-ID: <333767.c2299342928@nixpkgs.nixlore.dev>
In-Reply-To: <333767@nixpkgs.nixlore.dev>
References: <333767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333767#issuecomment-2299342928
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Double checked that non of the hashes changed and just the word `sha256` changed to `hash`:
```
{ fetchNuGet }: [
  (fetchNuGet { pname = "Azure.Core"; version = "1.36.0"; [-sha256-]{+hash+} = "sha256-lokfjW2wvgFu6bALLzNmDhXIz3HXoPuGX0WfGb9hmpI="; })
  (fetchNuGet { pname = "Azure.Storage.Blobs"; version = "12.19.1"; [-sha256-]{+hash+} = "sha256-E7QHJrhQjQjGhFq4GoQpyVGR6uKfA91NGcyziRf
dr2U="; })
  (fetchNuGet { pname = "Azure.Storage.Common"; version = "12.18.1"; [-sha256-]{+hash+} = "sha256-M10Ov1bBV1/U8R3Sp05apS3qFHONQRmAQakQsd
17X8I="; })
  (fetchNuGet { pname = "Castle.Core"; version = "4.4.0"; [-sha256-]{+hash+} = "sha256-7hLBAHnB+drr2yU4w3o05eMX2ADy/rXN3XRPBn1d7GY="; })
  (fetchNuGet { pname = "Microsoft.AspNet.WebApi.Client"; version = "5.2.9"; [-sha256-]{+hash+} = "sha256-CCytWp0v8C6NZa+o4cRXvA2u/ZOEA3
TiG9+luszAwes="; })
  (fetchNuGet { pname = "Microsoft.Bcl.AsyncInterfaces"; version = "1.1.1"; [-sha256-]{+hash+} = "sha256-fAcX4sxE0veWM1CZBtXR/Unky+6sE33
yrV7ohrWGKig="; })
  (fetchNuGet { pname = "Microsoft.CodeCoverage"; version = "17.2.0"; [-sha256-]{+hash+} = "sha256-ckbeFz5ArvZUE7w3EYiciBIGlmbmjwpxqWeAO
EKgHgU="; })
  (fetchNuGet { pname = "Microsoft.CSharp"; version = "4.0.1"; [-sha256-]{+hash+} = "sha256-0huoqR2CJ3Z9Q2peaKD09TV3E6saYSqDGZ290K8CrH8=
"; })
  (fetchNuGet { pname = "Microsoft.IdentityModel.Logging"; version = "5.2.1"; [-sha256-]{+hash+} = "sha256-b1wK8yssiKQxsFO7FFNQAffEu9r8c
3YPcIY+UWVS874="; })
  (fetchNuGet { pname = "Microsoft.IdentityModel.Tokens"; version = "5.2.1"; [-sha256-]{+hash+} = "sha256-APBQ+v+2RvfE98sHXzEIjujGYvMzut
4RtpGHvAsJZg8="; })
  (fetchNuGet { pname = "Microsoft.NET.Test.Sdk"; version = "17.2.0"; [-sha256-]{+hash+} = "sha256-IXyc+oc7EwalDaq+UkkWx3bhZC/H+SZ8rTHMi
87Allk="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Platforms"; version = "1.0.1"; [-sha256-]{+hash+} = "sha256-mZotlGZqtrqDSoBrZhsxFe6fuOv5/BIo0
w2Z2x0zVAU="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Platforms"; version = "1.0.1-rc2-24027"; [-sha256-]{+hash+} = "sha256-qNPzjQvYz+X3OGuN/cn3vHG
VFkUH1lEPJtlRjbYrHKg="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Platforms"; version = "1.1.0"; [-sha256-]{+hash+} = "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl
9ObJ0IOcCM="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Platforms"; version = "1.1.1"; [-sha256-]{+hash+} = "sha256-8hLiUKvy/YirCWlFwzdejD2Db3DaXhHxT
7GSZx/znJg="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Platforms"; version = "2.0.0"; [-sha256-]{+hash+} = "sha256-IEvBk6wUXSdyCnkj6tHahOJv290tVVT8t
yemYcR0Yro="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Runtime"; version = "1.0.2-rc2-24027"; [-sha256-]{+hash+} = "sha256-EO7lnnodbx7XgVWRtqQbYFwwb
SFxGB9FRDSgYYJt90Y="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Runtime.CoreCLR"; version = "1.0.2-rc2-24027"; [-sha256-]{+hash+} = "sha256-vZCfpwHH4vrzj9WPV
Jt4FeTjsjJf81op0D9Rt82XwBc="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Runtime.Native"; version = "1.0.2-rc2-24027"; [-sha256-]{+hash+} = "sha256-VOuY8bICze650uP6Bz
rUc5j/saFidG304VMvaetaF4Y="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Targets"; version = "1.0.1"; [-sha256-]{+hash+} = "sha256-lxxw/Gy32xHi0fLgFWNj4YTFBSBkjx5l6uc
mbTyf7V4="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Targets"; version = "1.0.1-rc2-24027"; [-sha256-]{+hash+} = "sha256-sv12e7PuIV06abQV2ms4fotpQ
CyuufMsIOWoqSUqJMg="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Targets"; version = "1.1.0"; [-sha256-]{+hash+} = "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKA
uN4bjfaQ="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Targets"; version = "1.1.3"; [-sha256-]{+hash+} = "sha256-WLsf1NuUfRWyr7C7Rl9jiua9jximnVvzy6n
k2D2bVRc="; })
  (fetchNuGet { pname = "Microsoft.NETCore.Windows.ApiSets"; version = "1.0.1-rc2-24027"; [-sha256-]{+hash+} = "sha256-HezmYiv8wL03Ok3FF
BtAULe2yOUjjXfj9wPHE8hNlQw="; })
...skipping...
  (fetchNuGet { pname = "System.Threading.Tasks"; version = "4.0.11-rc2-24027"; [-sha256-]{+hash+} = "sha256-ADtupyd4h9YLTqIE9t/30CrUka0+CFI9C9KP2ttvTzs="; })
  (fetchNuGet { pname = "System.Threading.Tasks"; version = "4.3.0"; [-sha256-]{+hash+} = "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="; })
  (fetchNuGet { pname = "System.Threading.Tasks.Extensions"; version = "4.0.0"; [-sha256-]{+hash+} = "sha256-+YdcPkMhZhRbMZHnfsDwpNbUkr31X7pQFGxXYcAPZbE="; })
  (fetchNuGet { pname = "System.Threading.Tasks.Extensions"; version = "4.0.0-rc2-24027"; [-sha256-]{+hash+} = "sha256-z9+gWBZBjNoG7P5F0RHMVA4VxAw8Farnf0a94S9uGoE="; })
  (fetchNuGet { pname = "System.Threading.Tasks.Extensions"; version = "4.3.0"; [-sha256-]{+hash+} = "sha256-X2hQ5j+fxcmnm88Le/kSavjiGOmkcumBGTZKBLvorPc="; })
  (fetchNuGet { pname = "System.Threading.Tasks.Extensions"; version = "4.5.1"; [-sha256-]{+hash+} = "sha256-3NeBC+r7eTVz3f+cEm1NkVhxSr7LrYGX/NdUwje9ecY="; })
  (fetchNuGet { pname = "System.Threading.Tasks.Extensions"; version = "4.5.4"; [-sha256-]{+hash+} = "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng="; })
  (fetchNuGet { pname = "System.Threading.ThreadPool"; version = "4.3.0"; [-sha256-]{+hash+} = "sha256-wW0QdvssRoaOfQLazTGSnwYTurE4R8FxDx70pYkL+gg="; })
  (fetchNuGet { pname = "System.Threading.Timer"; version = "4.0.1-rc2-24027"; [-sha256-]{+hash+} = "sha256-B3qiX7GvZ6wU9lyg4BEQhspVq0LGcF/W4H+4RwWJfBo="; })
  (fetchNuGet { pname = "System.Threading.Timer"; version = "4.3.0"; [-sha256-]{+hash+} = "sha256-pmhslmhQhP32TWbBzoITLZ4BoORBqYk25OWbru04p9s="; })
  (fetchNuGet { pname = "System.Xml.ReaderWriter"; version = "4.0.11"; [-sha256-]{+hash+} = "sha256-haZAFFQ9Sl2DhfvEbdx2YRqKEoxNMU5STaqpMmXw0zA="; })
  (fetchNuGet { pname = "System.Xml.ReaderWriter"; version = "4.0.11-rc2-24027"; [-sha256-]{+hash+} = "sha256-jYxZjqyHIpC4g3QngWbA3joMg0DQBRWeyWviauJ73G8="; })
  (fetchNuGet { pname = "System.Xml.ReaderWriter"; version = "4.3.0"; [-sha256-]{+hash+} = "sha256-QQ8KgU0lu4F5Unh+TbechO//zaAGZ4MfgvW72Cn1hzA="; })
  (fetchNuGet { pname = "System.Xml.XDocument"; version = "4.0.11"; [-sha256-]{+hash+} = "sha256-KPz1kxe0RUBM+aoktJ/f9p51GudMERU8Pmwm//HdlFg="; })
  (fetchNuGet { pname = "System.Xml.XDocument"; version = "4.0.11-rc2-24027"; [-sha256-]{+hash+} = "sha256-P9yCIlkbOAhF03mTF/T+iLKEXSIcncoVDbgbplykb+c="; })
  (fetchNuGet { pname = "System.Xml.XDocument"; version = "4.3.0"; [-sha256-]{+hash+} = "sha256-rWtdcmcuElNOSzCehflyKwHkDRpiOhJJs8CeQ0l1CCI="; })
  (fetchNuGet { pname = "System.Xml.XmlDocument"; version = "4.3.0"; [-sha256-]{+hash+} = "sha256-kbuV4Y7rVJkfMp2Kgoi8Zvdatm9CZNmlKB3GZgANvy4="; })
  (fetchNuGet { pname = "System.Xml.XmlSerializer"; version = "4.3.0"; [-sha256-]{+hash+} = "sha256-IqTGPENWYoI06x2NHFPVtHlLEq9tazbom32bFLom6h4="; })
  (fetchNuGet { pname = "xunit"; version = "2.7.1"; [-sha256-]{+hash+} = "sha256-cf9vLYPIOvBGiUoUept+1NJfuhpSSdCFQSr6+XFde6E="; })
  (fetchNuGet { pname = "xunit.abstractions"; version = "2.0.3"; [-sha256-]{+hash+} = "sha256-0D1y/C34iARI96gb3bAOG8tcGPMjx+fMabTPpydGlAM="; })
  (fetchNuGet { pname = "xunit.analyzers"; version = "1.12.0"; [-sha256-]{+hash+} = "sha256-ZqbNShkNckXsZTght1ZlzkJyfd/e8oPtjSMDsJwqGuo="; })
  (fetchNuGet { pname = "xunit.assert"; version = "2.7.1"; [-sha256-]{+hash+} = "sha256-RisnpE0ov99xyrxFywIctzzVnxwXb/HEp9E0dOAq4Ns="; })
  (fetchNuGet { pname = "xunit.core"; version = "2.7.1"; [-sha256-]{+hash+} = "sha256-3+w1MZ/USIUqQbnyQT4ocgYfghpSoxawZN3E5EhtJ9M="; })
  (fetchNuGet { pname = "xunit.extensibility.core"; version = "2.7.1"; [-sha256-]{+hash+} = "sha256-6AUG4c+cKswwoR2RMz+rrBjhdkIlGiRNxfLPkqKY8gI="; })
  (fetchNuGet { pname = "xunit.extensibility.execution"; version = "2.7.1"; [-sha256-]{+hash+} = "sha256-3LEbfaJ2Uu/PWQW4NGONPr5SxZwy3Sj5yCWO6gy7IOk="; })
  (fetchNuGet { pname = "xunit.runner.visualstudio"; version = "2.4.1"; [-sha256-]{+hash+} = "sha256-Fm5DjFXZJzTJuApib0thPGUD0w0eavfBfSh9FOYtljo="; })
  (fetchNuGet { pname = "YamlDotNet.Signed"; version = "5.3.0"; [-sha256-]{+hash+} = "sha256-K/aWN3NDNkfIxBvxcr8+4AJ/bVBZ2LWC2ef9L5Qq174="; })
]
```
