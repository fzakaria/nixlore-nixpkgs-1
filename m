From: "0david0mp" <0david0mp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: get gtk dialogs working
Date: Tue, 01 Jul 2025 15:47:04 +0000
Message-ID: <421226.rc2177941122@nixpkgs.nixlore.dev>
In-Reply-To: <421226.rc2177751185@nixpkgs.nixlore.dev>
References: <421226@nixpkgs.nixlore.dev> <421226.rc2177751185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421226#discussion_r2177941122
X-GitHub-Login: 0david0mp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -23,6 +24,7 @@
>    vulkan-headers,
>    vulkan-loader,
>    wayland,
> +  wrapGAppsHook4,

sorry, i don't really know why, but i have changed gtk version `gtk4` and it doesn't work.  Is there any reason why the version should be the same (compatibility issues or alike)?
