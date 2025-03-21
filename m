From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 4.3.2 -> 4.4.0
Date: Fri, 21 Mar 2025 05:59:42 +0000
Message-ID: <391594.rc2006899151@nixpkgs.nixlore.dev>
In-Reply-To: <391594.patch.310df2b3acd7@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev> <391594.patch.310df2b3acd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594#discussion_r2006899151
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -114,42 +112,15 @@ in
> [...]
> -  srcs = [
> -    (fetchzip {
> -      name = "source";
> -      url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
> -      hash = "sha256-LCU2JpQbvQ+W/jC+H8J2suh+X5sTLOG9TcE2EeHqVh4=";
> -    })
> -    (fetchgit {
> -      name = "assets";

Maybe my crash and glitch came from missing some assets?
