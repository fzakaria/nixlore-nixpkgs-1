From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace wrapGAppsHook with wrapGAppsHook4 for gtk4 apps
Date: Fri, 05 Apr 2024 15:05:07 +0000
Message-ID: <301865.rc1553825220@nixpkgs.nixlore.dev>
In-Reply-To: <301865.rc1553820923@nixpkgs.nixlore.dev>
References: <301865@nixpkgs.nixlore.dev> <301865.rc1553820923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301865#discussion_r1553825220
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/almanah/default.nix b/pkgs/applications/misc/almanah/default.nix
> @@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
>      ninja
>      pkg-config
>      python3
> -    wrapGAppsHook
> +    wrapGAppsHook4

Oh, seems to be a mistake triggered by that evolution-data-server
