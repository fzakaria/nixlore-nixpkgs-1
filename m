From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Mon, 26 Feb 2024 09:12:06 +0000
Message-ID: <278374.rc1502263294@nixpkgs.nixlore.dev>
In-Reply-To: <278374.rc1501972027@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.rc1501972027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1502263294
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +    geonames
> +    gnome-desktop
> +    gsettings-qt
> +    gtk3
> +    icu
> +    json-glib
> +    qtbase
> +    qtdeclarative

Can do. It was already getting propagated by `qtmultimedia`, but no harm in being explicit about it.
