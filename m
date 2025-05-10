From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix mount regression
Date: Sat, 10 May 2025 18:50:44 +0000
Message-ID: <405952.rc2083268798@nixpkgs.nixlore.dev>
In-Reply-To: <405952.patch.724e4993e316@nixpkgs.nixlore.dev>
References: <405952@nixpkgs.nixlore.dev> <405952.patch.724e4993e316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405952#discussion_r2083268798
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
>        ./rtcwake-search-PATH-for-shutdown.patch
>        # https://github.com/util-linux/util-linux/pull/3013
>        ./fix-darwin-build.patch
> +      # https://github.com/util-linux/util-linux/pull/3479 (fixes https://github.com/util-linux/util-linux/issues/3474)
> +      ./fix-mount-regression.patch

We should use fetchpatch with the patch URL. Just put .patch after the URL.
