From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pkgs/applications: Fix some unstableGitUpdater users
Date: Tue, 30 Apr 2024 04:07:32 +0000
Message-ID: <307745.rc1584101775@nixpkgs.nixlore.dev>
In-Reply-To: <307745.rc1583893988@nixpkgs.nixlore.dev>
References: <307745@nixpkgs.nixlore.dev> <307745.rc1583893988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307745#discussion_r1584101775
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/retroarch-assets.nix b/pkgs/applications/emulators/retroarch/retroarch-assets.nix
> @@ -6,7 +6,7 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "retroarch-assets";
> -  version = "unstable-2024-04-24";
> +  version = "0-unstable-2024-04-24";

Oops, yup. Fixed.
