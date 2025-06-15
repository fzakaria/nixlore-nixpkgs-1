From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: restrict X-mount.subdir to real mounts
Date: Sun, 15 Jun 2025 07:43:07 +0000
Message-ID: <414405.rc2147480452@nixpkgs.nixlore.dev>
In-Reply-To: <414405.rc2131699967@nixpkgs.nixlore.dev>
References: <414405@nixpkgs.nixlore.dev> <414405.rc2131699967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414405#discussion_r2147480452
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -50,6 +50,8 @@ stdenv.mkDerivation (finalPackage: rec {
>        ./fix-darwin-build.patch
>        # https://github.com/util-linux/util-linux/pull/3479 (fixes https://github.com/util-linux/util-linux/issues/3474)
>        ./fix-mount-regression.patch
> +      ./libmount-subdir-remove-unused-code.patch

added in latest push
