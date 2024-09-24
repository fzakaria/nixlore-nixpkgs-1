From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmacmolplt: add wrapGAppsHook for non GTK desktops
Date: Tue, 24 Sep 2024 13:35:02 +0000
Message-ID: <344175.rc1773362917@nixpkgs.nixlore.dev>
In-Reply-To: <344175.rc1773340879@nixpkgs.nixlore.dev>
References: <344175@nixpkgs.nixlore.dev> <344175.rc1773340879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344175#discussion_r1773362917
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/wxmacmolplt/default.nix b/pkgs/applications/science/chemistry/wxmacmolplt/default.nix
> @@ -7,6 +7,7 @@
>  , pkg-config
>  , xorg
>  , autoreconfHook
> +, wrapGAppsHook

Ah, `wrapGAppsHook` is now merely an alias to `wrapGAppsHook3`. Fixed.
