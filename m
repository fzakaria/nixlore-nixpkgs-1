From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] follow: init at 0.0.1-alpha.17
Date: Fri, 20 Sep 2024 02:18:55 +0000
Message-ID: <341356.rc1767828849@nixpkgs.nixlore.dev>
In-Reply-To: <341356.rc1767536595@nixpkgs.nixlore.dev>
References: <341356@nixpkgs.nixlore.dev> <341356.rc1767536595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341356#discussion_r1767828849
X-GitHub-Login: iosmanthus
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

Roger.
