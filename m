From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshell: update description and platforms
Date: Thu, 26 Jun 2025 23:33:12 +0000
Message-ID: <419717.rc2170263994@nixpkgs.nixlore.dev>
In-Reply-To: <419717.rc2165585822@nixpkgs.nixlore.dev>
References: <419717@nixpkgs.nixlore.dev> <419717.rc2165585822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419717#discussion_r2170263994
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
> @@ -27,15 +29,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    buildInputs = [
> +    gtk4
>      gtk4-layer-shell
>    ];
>  
>    meta = {
> -    description = "CLI/GUI that allows switching between windows in Hyprland";
> +    description = "A modern GTK4-based window switcher and application launcher for Hyprland";

@H3rmt this isn't resolved, description "[cannot] start with definite ('The') or indefinite ('A'/'An') article," see https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
