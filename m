From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mapproxy:_4.1.2_=E2=86=92_5.0.0?=
Date: Thu, 03 Jul 2025 09:00:33 +0000
Message-ID: <420854.rc2182251760@nixpkgs.nixlore.dev>
In-Reply-To: <420854.patch.771770ca5b79@nixpkgs.nixlore.dev>
References: <420854@nixpkgs.nixlore.dev> <420854.patch.771770ca5b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420854#discussion_r2182251760
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
> @@ -2,24 +2,27 @@
> [...]
>    fetchFromGitHub,
>  
> -  python3Packages,
> +  python312Packages,
>  }:
>  
> +let
> +  python3Packages = python312Packages;

Why is Python version pinned to 3.12 ? I can't see anything related mentioned in mapproxy 5.0.0. release notes .
