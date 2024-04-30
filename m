From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync 3.8.7.50516 -> 3.9.1.60010 | insync-emblem-icons: init at 3.8.7.50516 | insync-nautilus: fixes
Date: Tue, 30 Apr 2024 12:18:19 +0000
Message-ID: <305780.rc1584702593@nixpkgs.nixlore.dev>
In-Reply-To: <305780.rc1580047042@nixpkgs.nixlore.dev>
References: <305780@nixpkgs.nixlore.dev> <305780.rc1580047042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305780#discussion_r1584702593
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync-emblem-icons/package.nix b/pkgs/by-name/in/insync-emblem-icons/package.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, dpkg
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "insync-emblem-icons";

done
