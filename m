From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mapproxy:_4.1.2_=E2=86=92_5.0.0?=
Date: Thu, 03 Jul 2025 09:17:23 +0000
Message-ID: <420854.rc2182289798@nixpkgs.nixlore.dev>
In-Reply-To: <420854.rc2182251760@nixpkgs.nixlore.dev>
References: <420854@nixpkgs.nixlore.dev> <420854.rc2182251760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420854#discussion_r2182289798
X-GitHub-Login: sikmir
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

Perhaps we can drop `future` (compatibility layer between Python 2 and Python 3) dependency.
