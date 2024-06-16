From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Sun, 16 Jun 2024 18:06:37 +0000
Message-ID: <319628.rc1641938856@nixpkgs.nixlore.dev>
In-Reply-To: <319628.rc1639118353@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev> <319628.rc1639118353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#discussion_r1641938856
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/create-dmg/package.nix b/pkgs/by-name/cr/create-dmg/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation (finalAttrs: {

I didn't even know `stdenvNoCC` was a thing, thanks for the pointer! Switched to it on the most recent commit.
