From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledfx: 2.0.94 -> 2.0.96
Date: Fri, 05 Apr 2024 09:58:46 +0000
Message-ID: <301621.rc1553305726@nixpkgs.nixlore.dev>
In-Reply-To: <301621.patch.28788504236a@nixpkgs.nixlore.dev>
References: <301621@nixpkgs.nixlore.dev> <301621.patch.28788504236a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301621#discussion_r1553305726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ledfx/default.nix b/pkgs/applications/audio/ledfx/default.nix
> @@ -20,13 +21,14 @@ python3.pkgs.buildPythonPackage rec {
>      "rpi-ws281x"
>    ];
>  
> -  nativeBuildInputs = with python3.pkgs; [
> +  build-system = with python3.pkgs; [
>      cython

cython is not a build system, is it?
