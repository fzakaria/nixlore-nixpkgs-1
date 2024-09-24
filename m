From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmacmolplt: add wrapGAppsHook for non GTK desktops
Date: Tue, 24 Sep 2024 13:22:22 +0000
Message-ID: <344175.rc1773340879@nixpkgs.nixlore.dev>
In-Reply-To: <344175.patch.4f973917c76c@nixpkgs.nixlore.dev>
References: <344175@nixpkgs.nixlore.dev> <344175.patch.4f973917c76c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344175#discussion_r1773340879
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/wxmacmolplt/default.nix b/pkgs/applications/science/chemistry/wxmacmolplt/default.nix
> @@ -7,6 +7,7 @@
>  , pkg-config
>  , xorg
>  , autoreconfHook
> +, wrapGAppsHook

There is only `wrapGAppsHook3` or `wrapGAppsHook4` now.
