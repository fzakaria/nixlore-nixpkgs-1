From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-periphery: init at 2.4.2
Date: Sat, 20 Jan 2024 18:53:52 +0000
Message-ID: <282375.rc1460608821@nixpkgs.nixlore.dev>
In-Reply-To: <282375.rc1460599342@nixpkgs.nixlore.dev>
References: <282375@nixpkgs.nixlore.dev> <282375.rc1460599342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282375#discussion_r1460608821
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-periphery/package.nix b/pkgs/by-name/c-/c-periphery/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {

hm, what do you mean?
