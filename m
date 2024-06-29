From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sat, 29 Jun 2024 19:55:17 +0000
Message-ID: <313013.rc1659969162@nixpkgs.nixlore.dev>
In-Reply-To: <313013.patch.12e1a9c466d0@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev> <313013.patch.12e1a9c466d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#discussion_r1659969162
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelda64recomp/package.nix b/pkgs/by-name/ze/zelda64recomp/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +  copyDesktopItems,
> +  wrapGAppsHook3,
> +}:
> +
> +let
> +
> +  # rt64 requires a specific version
> +  directx' = directx-shader-compiler.overrideAttrs rec {

I believe this version is on Nixpkgs, please rebase and remove this override.
