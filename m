From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Mon, 06 May 2024 13:30:18 +0000
Message-ID: <309064.rc1591018554@nixpkgs.nixlore.dev>
In-Reply-To: <309064.patch.d9a096606cf6@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.patch.d9a096606cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1591018554
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41186,4 +41184,22 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  ### BY-NAME
> +
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {

Is there any particular reason why it's been moved to the bottom of the file?
(Asking because `shaderc-changes.patch` is also a thing on PCSX2 (#305509), and I didn't know about `excludes`, so I'm wondering whether to do the exact same thing with PCSX2.)
