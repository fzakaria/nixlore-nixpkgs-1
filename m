From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Wed, 24 Apr 2024 15:45:53 +0000
Message-ID: <306548.rc1578122825@nixpkgs.nixlore.dev>
In-Reply-To: <306548.patch.df998dfb81a5@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev> <306548.patch.df998dfb81a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#discussion_r1578122825
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -19,32 +17,30 @@
> [...]
>  
>    nativeBuildInputs = [
> -    appstream-glib
> -    desktop-file-utils # for update-desktop-database
> -    glib
>      gobject-introspection
>      meson
> +    cmake

Have you tried not adding cmake? Was it because meson complaining cmake wasn't exist?
