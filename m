From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: 0.6.6 -> 0.7.0
Date: Sat, 23 Dec 2023 16:42:28 +0000
Message-ID: <276307.rc1435649018@nixpkgs.nixlore.dev>
In-Reply-To: <276307.patch.e4ef1c87cc55@nixpkgs.nixlore.dev>
References: <276307@nixpkgs.nixlore.dev> <276307.patch.e4ef1c87cc55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276307#discussion_r1435649018
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33304,7 +33304,7 @@ with pkgs;
>    lame = callPackage ../development/libraries/lame { };
>  
>    labwc = callPackage ../by-name/la/labwc/package.nix {
> -    wlroots = wlroots_0_16;
> +    wlroots = wlroots_0_17;

Oh, it explains the (lack of) auto-update...
