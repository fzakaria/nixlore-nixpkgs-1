From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: get gtk dialogs working
Date: Tue, 01 Jul 2025 14:25:21 +0000
Message-ID: <421226.rc2177751185@nixpkgs.nixlore.dev>
In-Reply-To: <421226.patch.343210022a5f@nixpkgs.nixlore.dev>
References: <421226@nixpkgs.nixlore.dev> <421226.patch.343210022a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421226#discussion_r2177751185
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -23,6 +24,7 @@
>    vulkan-headers,
>    vulkan-loader,
>    wayland,
> +  wrapGAppsHook4,

Why do you use `wrapGAppsHook4` with `gtk3`? Shouldn't it be either `wrapGAppsHook3` or `gtk4`?
