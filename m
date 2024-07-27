From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.traittypes: unstable-2019-06-23 -> 0.2.1-unstable-2020-07-17
Date: Sat, 27 Jul 2024 11:49:34 +0000
Message-ID: <330236.rc1693945835@nixpkgs.nixlore.dev>
In-Reply-To: <330236.patch.e220b2cf081e@nixpkgs.nixlore.dev>
References: <330236@nixpkgs.nixlore.dev> <330236.patch.e220b2cf081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330236#discussion_r1693945835
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/traittypes/default.nix b/pkgs/development/python-modules/traittypes/default.nix
> @@ -14,47 +13,40 @@
>  
>  buildPythonPackage rec {
>    pname = "traittypes";
> -  version = "unstable-2019-06-23";
> -  format = "setuptools";
> +  version = "unstable-2020-07-17";

```suggestion
  version = "0.2.1-unstable-2020-07-17";
```
