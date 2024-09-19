From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] follow: init at 0.0.1-alpha.17
Date: Thu, 19 Sep 2024 20:11:16 +0000
Message-ID: <341356.rc1767536595@nixpkgs.nixlore.dev>
In-Reply-To: <341356.patch.46acebfcb715@nixpkgs.nixlore.dev>
References: <341356@nixpkgs.nixlore.dev> <341356.patch.46acebfcb715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341356#discussion_r1767536595
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/follow/package.nix b/pkgs/by-name/fo/follow/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  lib,
> +  makeDesktopItem,
> +  makeWrapper,
> +  nodejs,
> +  pnpm,
> +  stdenv,
> +}:
> +let

This is purely aesthetic, but we'd better just drop the let in block.
