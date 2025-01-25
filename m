From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnustep: move to by-name and propagate dependencies
Date: Sat, 25 Jan 2025 19:07:09 +0000
Message-ID: <276395.rc1929594759@nixpkgs.nixlore.dev>
In-Reply-To: <276395.patch.4d96ec04543a@nixpkgs.nixlore.dev>
References: <276395@nixpkgs.nixlore.dev> <276395.patch.4d96ec04543a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276395#discussion_r1929594759
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16792,9 +16792,6 @@ with pkgs;
>  
>    gnome-session-ctl = callPackage ../by-name/gn/gnome-session/ctl.nix { };
>  
> -  # Using 43 to match Mutter used in Pantheon
> -  gnustep = recurseIntoAttrs (callPackage ../desktops/gnustep { });

Please add a deprecation notice for `gnustep` in `pkgs/top-level/aliases.nix`, thanks.
