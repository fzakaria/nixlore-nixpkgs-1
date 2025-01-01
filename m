From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owmods-gui: init at 0.15.0
Date: Wed, 01 Jan 2025 04:33:07 +0000
Message-ID: <369213.rc1900319963@nixpkgs.nixlore.dev>
In-Reply-To: <369213.patch.5812c8fb3d5a@nixpkgs.nixlore.dev>
References: <369213@nixpkgs.nixlore.dev> <369213.patch.5812c8fb3d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369213#discussion_r1900319963
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  meta = {
> +    description = "GUI version of the mod manager for Outer Wilds Mod Loader";
> +    homepage = "https://github.com/ow-mods/ow-mod-man/tree/main/owmods_gui";
> +    downloadPage = "https://github.com/ow-mods/ow-mod-man/releases/tag/gui_v${version}";
> +    changelog = "https://github.com/ow-mods/ow-mod-man/releases/tag/gui_v${version}";
> +    mainProgram = "outer-wilds-mod-manager";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl3;

gpl3Only or gpl3Plus?
