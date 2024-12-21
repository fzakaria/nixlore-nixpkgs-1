From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sat, 21 Dec 2024 17:50:40 +0000
Message-ID: <367011.rc1894663941@nixpkgs.nixlore.dev>
In-Reply-To: <367011.patch.32ff266fcb34@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.patch.32ff266fcb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894663941
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -83,6 +90,9 @@ buildPythonPackage rec {
>      changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
>      license = licenses.mit;
>      platforms = [ "aarch64-darwin" ];
> -    maintainers = with maintainers; [ viraptor ];
> +    maintainers = with maintainers; [
> +      viraptor
> +      Gabriella439
> +    ];

It'd also be nice to put that in a separate commit.
