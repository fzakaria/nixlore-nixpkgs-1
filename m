From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Wed, 24 Apr 2024 22:43:19 +0000
Message-ID: <306548.rc1578600543@nixpkgs.nixlore.dev>
In-Reply-To: <306548.rc1578125636@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev> <306548.rc1578125636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#discussion_r1578600543
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -19,32 +17,30 @@
> [...]
> -    appstream-glib
> -    desktop-file-utils # for update-desktop-database
> -    glib
>      gobject-introspection
>      meson
> +    cmake
>      ninja
>      makeWrapper

required for build to succeed, will fail without
