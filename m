From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Sat, 31 Aug 2024 14:26:55 +0000
Message-ID: <332733.rc1739729923@nixpkgs.nixlore.dev>
In-Reply-To: <332733.rc1739726344@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.rc1739726344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1739729923
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,29 +1,40 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  electron_30,
> +  dpkg,
> +  makeWrapper,
> +  commandLineArgs ? "",

@dotlambda It is the same thing as google-chrome. 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-chrome/package.nix

It's unnecessary to discuss if this argument is required in this PR. You can open a tree-wide PR to delete `commandLineArgs`
