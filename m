From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 22 Aug 2024 18:37:39 +0000
Message-ID: <331150.rc1727638013@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1727508934@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1727508934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1727638013
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -67,6 +75,26 @@ buildDotnetModule rec {
>  
>    executables = [ meta.mainProgram ];
>  
> +  # FIXME: should some of these go in dotnetTestFlags and/or dotnetFlags?
> +  dotnetBuildFlags =
> +    let
> +      # From https://nexus-mods.github.io/NexusMods.App/developers/Contributing/#for-package-maintainers
> +      # TODO: add DefineConstants support to buildDotnetModule

Ah, I've done it myself this way before too. I'd be happy to provide a constant like this upstream if the others there wouldn't mind.
