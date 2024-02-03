From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retdec: 3.2 -> 5.0
Date: Sat, 03 Feb 2024 12:16:33 +0000
Message-ID: <285950.rc1477057511@nixpkgs.nixlore.dev>
In-Reply-To: <285950.patch.c099d6661bd6@nixpkgs.nixlore.dev>
References: <285950@nixpkgs.nixlore.dev> <285950.patch.c099d6661bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285950#discussion_r1477057511
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -15,131 +15,131 @@
> [...]
> +    rev = "refs/tags/v${self.version}";
> +    sha256 = "sha256-H4e+aSgdBBbG6X6DzHGiDEIASPwBVNVsfHyeBTQLAKI=";
>    };
> 
> +  patches = [
> +    # gcc 13 compatibility
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/avast/retdec/pull/1153.patch";

Use a stable link that refers to a commit hash instaed:

https://github.com/avast/retdec/commit/dbaab2c3d17b1eae22c581e8ab6bfefadf4ef6ae.patch
