From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspeedcube: init at 1.0.6
Date: Sat, 01 Jun 2024 19:43:32 +0000
Message-ID: <307226.rc1623272787@nixpkgs.nixlore.dev>
In-Reply-To: <307226.patch.3123ed5324e9@nixpkgs.nixlore.dev>
References: <307226@nixpkgs.nixlore.dev> <307226.patch.3123ed5324e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307226#discussion_r1623272787
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +, vulkan-extension-layer
> +, vulkan-headers
> +, vulkan-loader
> +, vulkan-tools
> +, vulkan-tools-lunarg
> +, vulkan-validation-layers
> +, wayland
> +, wrapGAppsHook

`wrapGAppsHook` should be either `wrapGAppsHook3` for gtk3 apps or `wrapGAppsHook4` for gtk4 apps.
