From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Wed, 01 May 2024 22:39:02 +0000
Message-ID: <300051.rc1586893814@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545311639@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545311639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1586893814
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

yeah moving it to a let statement or directly adding it to nixpkgs might be a better idea.
