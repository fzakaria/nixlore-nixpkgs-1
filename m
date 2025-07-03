From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.41 -> 2.41.1
Date: Thu, 03 Jul 2025 08:51:09 +0000
Message-ID: <422015.rc2182233117@nixpkgs.nixlore.dev>
In-Reply-To: <422015.patch.e6b8ad33ff67@nixpkgs.nixlore.dev>
References: <422015@nixpkgs.nixlore.dev> <422015.patch.e6b8ad33ff67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422015#discussion_r2182233117
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -36,23 +36,16 @@ let
> [...]
> -      ./fix-darwin-build.patch
> -      # https://github.com/util-linux/util-linux/pull/3479 (fixes https://github.com/util-linux/util-linux/issues/3474)
> -      ./fix-mount-regression.patch
> -      # https://github.com/util-linux/util-linux/pull/3530
> -      ./libmount-subdir-remove-unused-code.patch
> -      ./libmount-subdir-restrict-for-real-mounts-only.patch
>      ]
>      ++ lib.optionals (!stdenv.hostPlatform.isLinux) [

Hasn't made it in yet
