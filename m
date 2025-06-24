From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ut1999:_469d_=E2=86=92_469e-rc8?=
Date: Tue, 24 Jun 2025 11:46:40 +0000
Message-ID: <418715.rc2163738939@nixpkgs.nixlore.dev>
In-Reply-To: <418715.patch.aa5ed728e65f@nixpkgs.nixlore.dev>
References: <418715@nixpkgs.nixlore.dev> <418715.patch.aa5ed728e65f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418715#discussion_r2163738939
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -21,23 +21,24 @@
>  }:
>  
>  let
> -  version = "469d";
> +  version = "469e";
> +  version-suffix = "-rc8";

Wouldn't it be best if the suffix is also part of the version?
Since 496e-rc8 might not end up being `496e` if they release another candidate.
