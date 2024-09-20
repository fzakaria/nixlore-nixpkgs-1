From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Fri, 20 Sep 2024 09:14:27 +0000
Message-ID: <332733.rc1768267702@nixpkgs.nixlore.dev>
In-Reply-To: <332733.rc1739726344@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.rc1739726344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1768267702
X-GitHub-Login: kirillrdy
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

@Bot-wxt1221 is there a use case why you want to add `commandLineArgs` here ?
