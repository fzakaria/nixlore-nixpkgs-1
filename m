From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sun, 01 Jun 2025 20:40:31 +0000
Message-ID: <410737.rc2119574674@nixpkgs.nixlore.dev>
In-Reply-To: <410737.rc2119267275@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.rc2119267275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2119574674
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-rbw/package.nix b/pkgs/by-name/ro/rofi-rbw/package.nix
> @@ -1,10 +1,7 @@
> [...]
>    lib,
> -  buildPythonApplication,
> +  python3Packages,
>    fetchFromGitHub,
> -  configargparse,
> -  setuptools,
> -  poetry-core,
>    rbw,

Only a message in Matrix. Anyway, packages in by-name are only called with the top-level callPackage, hence different scope
