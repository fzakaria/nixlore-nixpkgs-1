From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpine-make-rootfs: init
Date: Wed, 18 Oct 2023 14:32:56 +0000
Message-ID: <261828.rc1363997260@nixpkgs.nixlore.dev>
In-Reply-To: <261828.rc1363937271@nixpkgs.nixlore.dev>
References: <261828@nixpkgs.nixlore.dev> <261828.rc1363937271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261828#discussion_r1363997260
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/alpine-make-rootfs/default.nix b/pkgs/tools/virtualization/alpine-make-rootfs/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper

Not a dependency, using `stdenvNoCC` now. Thanks for the review!
