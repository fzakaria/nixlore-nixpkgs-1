From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Wed, 24 Apr 2024 22:45:42 +0000
Message-ID: <306548.rc1578602219@nixpkgs.nixlore.dev>
In-Reply-To: <306548.rc1578122086@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev> <306548.rc1578122086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#discussion_r1578602219
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -19,32 +17,30 @@
> [...]
> -    glib
>      gobject-introspection
>      meson
> +    cmake
>      ninja
>      makeWrapper
>      pkg-config
> -    python3

as far as i can see according to the repository, it is no longer needed and the only reference to it, is to disable python in gstreamer.
