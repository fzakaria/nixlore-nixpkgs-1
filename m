From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: use pwntools beta version
Date: Mon, 11 Nov 2024 07:58:31 +0000
Message-ID: <354749.rc1836094890@nixpkgs.nixlore.dev>
In-Reply-To: <354749.patch.4de2b91b1784@nixpkgs.nixlore.dev>
References: <354749@nixpkgs.nixlore.dev> <354749.patch.4de2b91b1784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354749#discussion_r1836094890
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
> @@ -19,6 +19,17 @@
>    gdb-pt-dump,
>    poetry-core,
>  }:
> +let
> +  pwntools-beta = pwntools.overrideAttrs (oldAttrs: rec {

could you add a comment above stating why this is needed (i.e. error or upstream issue link)?
