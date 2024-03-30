From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 12:03:48 +0000
Message-ID: <300051.rc1545317501@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545311639@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545311639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545317501
X-GitHub-Login: HannesGitH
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

because filepicker is not in nixpkgs and i chose to not add it as its only used by vdhcoapp
