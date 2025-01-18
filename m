From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.traits: fix build
Date: Sat, 18 Jan 2025 16:08:46 +0000
Message-ID: <373698.rc1921098242@nixpkgs.nixlore.dev>
In-Reply-To: <373698.patch.9f99c0e05ef3@nixpkgs.nixlore.dev>
References: <373698@nixpkgs.nixlore.dev> <373698.patch.9f99c0e05ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373698#discussion_r1921098242
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
> @@ -3,12 +3,15 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "traits";
>    version = "6.4.3";
> -  format = "setuptools";
> +  pyproject = true;
> +  build-system = [ setuptools ];

```suggestion
```
