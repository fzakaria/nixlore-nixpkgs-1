From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmagnet: 0.9.5 -> 0.10.0
Date: Fri, 28 Mar 2025 16:38:15 +0000
Message-ID: <393985.rc2018999244@nixpkgs.nixlore.dev>
In-Reply-To: <393985.patch.19cbdf461bc7@nixpkgs.nixlore.dev>
References: <393985@nixpkgs.nixlore.dev> <393985.patch.19cbdf461bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393985#discussion_r2018999244
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitmagnet/package.nix b/pkgs/by-name/bi/bitmagnet/package.nix
> @@ -1,22 +1,22 @@
>  {
>    lib,
> -  buildGo122Module, # builds, but does not start on 1.23
> +  buildGo123Module,

My understanding was that a package should take `buildGoModule` and override it in `pkgs/top-level/all-packages.nix` if using the non-default version (making it easier to update it in the future).
