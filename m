From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dict2xml: 1.7.5 -> 1.7.6
Date: Thu, 08 Aug 2024 14:41:52 +0000
Message-ID: <333135.rc1709665729@nixpkgs.nixlore.dev>
In-Reply-To: <333135.patch.e32307360e74@nixpkgs.nixlore.dev>
References: <333135@nixpkgs.nixlore.dev> <333135.patch.e32307360e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333135#discussion_r1709665729
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dict2xml/default.nix b/pkgs/development/python-modules/dict2xml/default.nix
> @@ -17,7 +17,7 @@ buildPythonPackage rec {
>      owner = "delfick";
>      repo = "python-dict2xml";
>      rev = "refs/tags/release-${version}";
> -    hash = "sha256-GNvG1VFz/qkkTrKleMrq8n6kcIYtfhUlQMyCqH9uQzw=";
> +    hash = "sha256-5GnIVpG2xHKYv27sSjjmm8JsZ1YR9Mvc3SqE4SnE84o=";
>    };
>  
>    nativeBuildInputs = [ hatchling ];

```suggestion
  build-system = [ hatchling ];
```
