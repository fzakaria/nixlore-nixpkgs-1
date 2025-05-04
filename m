From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync-nautilus: 3.8.7.50516 -> 3.9.5.60024
Date: Sun, 04 May 2025 09:31:11 +0000
Message-ID: <403671.rc2072568302@nixpkgs.nixlore.dev>
In-Reply-To: <403671.patch.600a0d76d385@nixpkgs.nixlore.dev>
References: <403671@nixpkgs.nixlore.dev> <403671.patch.600a0d76d385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403671#discussion_r2072568302
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync-nautilus/package.nix b/pkgs/by-name/in/insync-nautilus/package.nix
> @@ -1,47 +1,42 @@
> [...]
>    dpkg,
>    nautilus-python,
> -  insync-emblem-icons,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "insync-nautilus";
> -  version = lib.getVersion insync-emblem-icons;

okay, that's fine. so, I guess we couldn't find latest insync-emblem-icon anywhere.
