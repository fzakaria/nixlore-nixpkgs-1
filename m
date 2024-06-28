From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Fri, 28 Jun 2024 01:37:12 +0000
Message-ID: <303924.rc1658008670@nixpkgs.nixlore.dev>
In-Reply-To: <303924.patch.ac249b87aec0@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.patch.ac249b87aec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1658008670
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, fetchurl, pkgs, lib, alsa-lib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tabby-terminal";
> +  version = "1.0.207";

nonblocking - but fyi, 1.0.208 is out
