From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etesync-dav: 0.34.0 -> 0.35.0
Date: Mon, 14 Jul 2025 14:04:37 +0000
Message-ID: <425030.rc2205033771@nixpkgs.nixlore.dev>
In-Reply-To: <425030.patch.c31419c0a595@nixpkgs.nixlore.dev>
References: <425030@nixpkgs.nixlore.dev> <425030.patch.c31419c0a595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425030#discussion_r2205033771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etesync-dav/package.nix b/pkgs/by-name/et/etesync-dav/package.nix
> @@ -8,14 +8,14 @@
>  }:
>  python3Packages.buildPythonApplication rec {
>    pname = "etesync-dav";
> -  version = "0.34.0";
> +  version = "0.35.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
would be cool if we could switch to the new setting
