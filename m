From: "alexpovel" <alexpovel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srgn: init at 0.10.2
Date: Mon, 20 May 2024 12:58:14 +0000
Message-ID: <293076.rc1606748621@nixpkgs.nixlore.dev>
In-Reply-To: <293076.patch.4c8c30b01663@nixpkgs.nixlore.dev>
References: <293076@nixpkgs.nixlore.dev> <293076.patch.4c8c30b01663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293076#discussion_r1606748621
X-GitHub-Login: alexpovel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "srgn";
> +  # the latest versioned release has broken unit tests, so we use the latest commit instead

We fixed this is https://github.com/alexpovel/srgn/issues/66 , so this wouldn't be necessary anymore, I believe!
