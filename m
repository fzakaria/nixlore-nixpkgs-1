From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 13:03:06 +0000
Message-ID: <357113.rc1853884637@nixpkgs.nixlore.dev>
In-Reply-To: <357113.rc1853854165@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev> <357113.rc1853854165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#discussion_r1853884637
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -22,7 +20,7 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-Kieh76RUrDEwdL04mvCXOqbXHasMMpXRqp0LwMOIHdM=";
>    };
>  
> -  cargoDeps = rustPlatform.importCargoLock {
> +  cargoLock = {

As you want. I can do it in a second time.
