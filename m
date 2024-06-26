From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metadata: init at 0.1.9
Date: Wed, 26 Jun 2024 23:55:36 +0000
Message-ID: <322773.rc1655654006@nixpkgs.nixlore.dev>
In-Reply-To: <322773.patch.179a8e8eba84@nixpkgs.nixlore.dev>
References: <322773@nixpkgs.nixlore.dev> <322773.patch.179a8e8eba84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322773#discussion_r1655654006
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, lib, fetchFromGitHub, pkg-config, ffmpeg, rustPlatform, asciidoc, libavutil }:

`libavutil` does not exist here.
