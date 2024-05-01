From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Wed, 01 May 2024 21:55:20 +0000
Message-ID: <300051.rc1586868102@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545311639@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545311639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1586868102
X-GitHub-Login: SuperSandro2000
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

This will fall apart as soon as another program is added to nixpkgs named filepicker which I am not sure if that will be caught in review.
