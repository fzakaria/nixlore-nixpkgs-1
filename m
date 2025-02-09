From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39.4 -> 2.40.4
Date: Sun, 09 Feb 2025 10:26:21 +0000
Message-ID: <376007.rc1948057665@nixpkgs.nixlore.dev>
In-Reply-To: <376007.rc1948036024@nixpkgs.nixlore.dev>
References: <376007@nixpkgs.nixlore.dev> <376007.rc1948036024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376007#discussion_r1948057665
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -27,21 +27,16 @@
> [...]
>      ./rtcwake-search-PATH-for-shutdown.patch
> -
> -    (fetchpatch {
> -      name = "basename.patch";
> -      url = "https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/patch/?id=77454e58d58f904cfdc02d3ca5bb65f1bd8739fc";
> -      hash = "sha256-ELWC4bYN3rvn9XIN0XgCo55pXNfS2VpbZWuwzRLfO/0=";
> -    })
> +    ./fix-darwin-build.patch

Added in 455db8c553d
