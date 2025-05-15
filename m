From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hf-xet: 1.1.0 -> 1.1.2
Date: Thu, 15 May 2025 16:32:52 +0000
Message-ID: <406587.rc2091581133@nixpkgs.nixlore.dev>
In-Reply-To: <406587.rc2086432409@nixpkgs.nixlore.dev>
References: <406587@nixpkgs.nixlore.dev> <406587.rc2086432409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406587#discussion_r2091581133
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hf-xet/default.nix b/pkgs/development/python-modules/hf-xet/default.nix
> @@ -28,7 +28,7 @@ buildPythonPackage rec {
>        src
>        sourceRoot
>        ;
> -    hash = "sha256-D6R2FFGDKB4VgMkflF441Ki8o1RCwBoumQ4oeNL/fnc=";
> +    hash = "sha256-qZUkHhE2lE+wNQkOPNuMoCUHcilwzRd0UG5JHC0vb+M=";
>    };

Good catch, fixed!
