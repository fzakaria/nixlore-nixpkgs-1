From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Fri, 14 Jun 2024 07:40:15 +0000
Message-ID: <319628.rc1639406742@nixpkgs.nixlore.dev>
In-Reply-To: <319628.rc1638994689@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev> <319628.rc1638994689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#discussion_r1639406742
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/create-dmg/package.nix b/pkgs/by-name/cr/create-dmg/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "create-dmg";
> +  version = "v1.2.2";

When changging this, also change the revision on `fetchFromGitHub` to:
`rev = "refs/tags/v${finalAttrs.version}";`
