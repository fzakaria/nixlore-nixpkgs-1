From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol.*: 1.4.5 -> 2.1.0
Date: Sat, 29 Mar 2025 19:21:47 +0000
Message-ID: <394379.rc2019956763@nixpkgs.nixlore.dev>
In-Reply-To: <394379.patch.bbde7f4c6619@nixpkgs.nixlore.dev>
References: <394379@nixpkgs.nixlore.dev> <394379.patch.bbde7f4c6619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394379#discussion_r2019956763
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
> @@ -11,7 +11,7 @@ buildNpmPackage {
>    inherit version src;
>    sourceRoot = "${src.name}/coolercontrol-ui";
>  
> -  npmDepsHash = "sha256-t+QShKaXpQuEzeeu/ljBBEzeYsxqvMpx5waDZ2gyPAI=";
> +  npmDepsHash = "sha256-Y1548pXJKByQ42UNsz8Opiui/tXcnfMhkshlZMTMC4I=";
>  
>    preBuild = ''
>      autoPatchelf node_modules/sass-embedded-linux-x64/dart-sass/src/dart

This patch is no longer needed. 
(This embedded dependency has been replaced with a non-binary alternative) 
So you can probably remove all this autoPatchelf stuff now.
