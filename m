From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Meson: refactor
Date: Sun, 22 Oct 2023 01:36:45 +0000
Message-ID: <262368.rc1367820604@nixpkgs.nixlore.dev>
In-Reply-To: <262368.patch.ca63dea98382@nixpkgs.nixlore.dev>
References: <262368@nixpkgs.nixlore.dev> <262368.patch.ca63dea98382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262368#discussion_r1367820604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5960,7 +5960,7 @@ with pkgs;
>  
>    merriweather-sans = callPackage ../data/fonts/merriweather-sans { };
>  
> -  meson = callPackage ../development/tools/build-managers/meson {
> +  meson = callPackage ../by-name/me/meson/package.nix {

We might as well remove those inherits which don't aid cross and otherwise the move is kinda meh.
