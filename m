From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dipc: init at 1.0.0
Date: Sun, 17 Mar 2024 18:20:10 +0000
Message-ID: <296404.rc1527578907@nixpkgs.nixlore.dev>
In-Reply-To: <296404.patch.265039b115dc@nixpkgs.nixlore.dev>
References: <296404@nixpkgs.nixlore.dev> <296404.patch.265039b115dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296404#discussion_r1527578907
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dipc/package.nix b/pkgs/by-name/di/dipc/package.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "depc";

typo?
