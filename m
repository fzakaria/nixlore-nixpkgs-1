From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-probability: 0.19.0 -> 0.21.0
Date: Wed, 08 Nov 2023 08:58:33 +0000
Message-ID: <266225.rc1386226628@nixpkgs.nixlore.dev>
In-Reply-To: <266225.patch.1cffb044be96@nixpkgs.nixlore.dev>
References: <266225@nixpkgs.nixlore.dev> <266225.patch.1cffb044be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266225#discussion_r1386226628
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -27,7 +27,7 @@
>  }:
>  
>  let
> -  version = "0.19.0";
> +  version = "0.22.1";
>    pname = "tensorflow_probability";

```suggestion
  pname = "tensorflow-probability";
```
Could you please normalize pname?
> Attribute names in python-packages.nix as well as pnames should match the library's name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This means that characters should be converted to lowercase and . and _ should be replaced by a single - (foo-bar-baz instead of Foo__Bar.baz).

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
