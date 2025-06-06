From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: restrict X-mount.subdir to real mounts
Date: Fri, 06 Jun 2025 07:51:39 +0000
Message-ID: <414405.rc2131699967@nixpkgs.nixlore.dev>
In-Reply-To: <414405.patch.5d8f5a0f8ec1@nixpkgs.nixlore.dev>
References: <414405@nixpkgs.nixlore.dev> <414405.patch.5d8f5a0f8ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414405#discussion_r2131699967
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -50,6 +50,8 @@ stdenv.mkDerivation (finalPackage: rec {
>        ./fix-darwin-build.patch
>        # https://github.com/util-linux/util-linux/pull/3479 (fixes https://github.com/util-linux/util-linux/issues/3474)
>        ./fix-mount-regression.patch
> +      ./libmount-subdir-remove-unused-code.patch

Can we point to the PR(s) that these come from in a comment? The reason is that they'll eventually get released, so we should be able to link to them.
