From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pynetbox: 7.3.4 -> 7.4.0
Date: Thu, 08 Aug 2024 16:09:40 +0000
Message-ID: <333250.rc1709846652@nixpkgs.nixlore.dev>
In-Reply-To: <333250.patch.f5417608ad41@nixpkgs.nixlore.dev>
References: <333250@nixpkgs.nixlore.dev> <333250.patch.f5417608ad41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333250#discussion_r1709846652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynetbox/default.nix b/pkgs/development/python-modules/pynetbox/default.nix
> @@ -12,14 +12,14 @@
> [...]
>    pname = "pynetbox";
> -  version = "7.3.4";
> +  version = "7.4.0";
>    format = "setuptools";
>  
>    src = fetchFromGitHub {
>      owner = "netbox-community";
>      repo = pname;

```suggestion
    repo = "pynetbox";
```
