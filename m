From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvtek: init at 0-unstable-2024-06-08
Date: Thu, 24 Oct 2024 10:48:01 +0000
Message-ID: <329972.rc1814743375@nixpkgs.nixlore.dev>
In-Reply-To: <329972.rc1814469367@nixpkgs.nixlore.dev>
References: <329972@nixpkgs.nixlore.dev> <329972.rc1814469367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329972#discussion_r1814743375
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cv/cvtek/package.nix b/pkgs/by-name/cv/cvtek/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "0-unstable-2024-06-08";
> +in

To avoid `rec` when the rev is a version tag.
