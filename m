From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshell: update description and platforms
Date: Wed, 25 Jun 2025 00:03:32 +0000
Message-ID: <419717.rc2165164555@nixpkgs.nixlore.dev>
In-Reply-To: <419717.patch.be3ad66d60fa@nixpkgs.nixlore.dev>
References: <419717@nixpkgs.nixlore.dev> <419717.patch.be3ad66d60fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419717#discussion_r2165164555
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
> @@ -27,15 +29,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    gtk4

btw I'm pretty sure this does nothing/is just a cosmetic change if you want it, since gtk4 is already a dependency of gtk4-layer-shell, but I could be wrong
