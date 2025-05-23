From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-vlm: init at 0.3.3
Date: Fri, 23 May 2025 11:37:04 +0000
Message-ID: <410121.rc2104406328@nixpkgs.nixlore.dev>
In-Reply-To: <410121.r2864119067@nixpkgs.nixlore.dev>
References: <410121@nixpkgs.nixlore.dev> <410121.r2864119067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410121#discussion_r2104406328
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -22,35 +30,34 @@ let
>    nlohmann_json = fetchFromGitHub {
>      owner = "nlohmann";
>      repo = "json";
> -    rev = "v3.11.3";
> +    tag = "v3.11.3";

This too.
