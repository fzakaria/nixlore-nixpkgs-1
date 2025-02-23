From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: remove references to opencl output in drivers output
Date: Sun, 23 Feb 2025 08:09:22 +0000
Message-ID: <384106.rc1966702707@nixpkgs.nixlore.dev>
In-Reply-To: <384106.patch.b48538d24756@nixpkgs.nixlore.dev>
References: <384106@nixpkgs.nixlore.dev> <384106.patch.b48538d24756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384106#discussion_r1966702707
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -339,7 +340,7 @@ in stdenv.mkDerivation {
>  
>      moveToOutput bin/intel_clc $driversdev
>      moveToOutput bin/mesa_clc $driversdev
> -    moveToOutput lib/gallium-pipe $opencl
> +    moveToOutput bin/vtn_bindgen $driversdev

This doesn't exist on 24.3.
