From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pdoc: 14.7.0 -> 15.0.0
Date: Sat, 19 Oct 2024 02:16:10 +0000
Message-ID: <349291.rc1807155599@nixpkgs.nixlore.dev>
In-Reply-To: <349291.patch.d8720e0fa84e@nixpkgs.nixlore.dev>
References: <349291@nixpkgs.nixlore.dev> <349291.patch.d8720e0fa84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349291#discussion_r1807155599
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
> @@ -11,11 +11,12 @@
> [...]
> +  nix-update-script,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pdoc";
> -  version = "14.7.0";
> +  version = "15.0.0";
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
and we can remove astunparse from the dependencies.
