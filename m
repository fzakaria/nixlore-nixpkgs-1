From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace wrapGAppsHook with wrapGAppsHook4 for gtk4 apps
Date: Fri, 05 Apr 2024 16:20:05 +0000
Message-ID: <301865.rc1553964542@nixpkgs.nixlore.dev>
In-Reply-To: <301865.rc1553827157@nixpkgs.nixlore.dev>
References: <301865@nixpkgs.nixlore.dev> <301865.rc1553827157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301865#discussion_r1553964542
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      vala
>      sassc
> -    wrapGAppsHook
> +    wrapGAppsHook4
>      python3
>      gtk3 # For gtk-update-icon-cache

This does use gtk4, it just adds gtk3 for the install script.
