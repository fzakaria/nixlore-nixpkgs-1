From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpine-make-rootfs: init
Date: Wed, 18 Oct 2023 13:57:23 +0000
Message-ID: <261828.rc1363937271@nixpkgs.nixlore.dev>
In-Reply-To: <261828@nixpkgs.nixlore.dev>
References: <261828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261828#discussion_r1363937271
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/alpine-make-rootfs/default.nix b/pkgs/tools/virtualization/alpine-make-rootfs/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper

Is the GCC compiler a dependency somehow?

If not, use `stdenvNoCC` instead.
