From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 14:52:18 +0000
Message-ID: <300051.rc1545415823@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545311639@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545311639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545415823
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/package.nix b/pkgs/by-name/vd/vdhcoapp/package.nix
> @@ -0,0 +1,75 @@
> +{ lib
> +, fetchFromGitHub
> +, buildNpmPackage
> +, toml2json
> +, nodejs
> +, ffmpeg
> +, callPackage
> +, filepicker ? callPackage ./filepicker.nix {}

i am not sure if "only used by vdhcoapp" should be the requirement to not expose that as general library, but i definetly see that it might not be very useful atm for others, so i guess that could be still okay. Resolved from my side
