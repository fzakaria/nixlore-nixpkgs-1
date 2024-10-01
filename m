From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Uppaal: init at 5.0.0
Date: Tue, 01 Oct 2024 13:44:26 +0000
Message-ID: <345571.rc1782872586@nixpkgs.nixlore.dev>
In-Reply-To: <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
References: <345571@nixpkgs.nixlore.dev> <345571.patch.4e0b430f1465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345571#discussion_r1782872586
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uppaal/package.nix b/pkgs/by-name/up/uppaal/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +  makeWrapper,
> +  jdk17,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  wrapGAppsHook,

Seems like ofborg is complaining about this, recommending to use either `wrapGAppsHook3` or `wrapGAppsHook4`. Not sure which to choose, but they are used for GTK 3 and GTK 4 respectively. Maybe you know?
