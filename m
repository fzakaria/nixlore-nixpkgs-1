From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 22 May 2025 07:42:47 +0000
Message-ID: <403064.rc2101871233@nixpkgs.nixlore.dev>
In-Reply-To: <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2101871233
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -179,22 +231,11 @@ let
> [...]
> +    ++ xdgDesktopPortalPkgs
> +    ++ targetPkgs pkgs;
>  
> -  # We add the `unpacked` zoom archive to the FHS env
> -  # and also bind-mount its `/opt` directory.
> -  # This should assist Zoom in finding all its
> -  # files in the places where it expects them to be.
> +  # We add the `unpacked` zoom archive to the FHS env and also bind-mount its `/opt` directory.

If we have to do this, we should put it in a separate commit.
