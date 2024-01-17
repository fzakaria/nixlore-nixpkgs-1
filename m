From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden.webvault: 2024.1.0 -> 2024.1.1
Date: Wed, 17 Jan 2024 09:53:13 +0000
Message-ID: <281425.rc1455119464@nixpkgs.nixlore.dev>
In-Reply-To: <281425.rc1454727684@nixpkgs.nixlore.dev>
References: <281425@nixpkgs.nixlore.dev> <281425.rc1454727684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281425#discussion_r1455119464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
> @@ -23,10 +37,10 @@ in buildNpmPackage rec {
> [...]
> +    hash = "sha256-695iCkFhPEyyI4ekbjsdWpxgPy+bX392/X30HyL4F4Y=";
>    };
>  
> -  npmDepsHash = "sha256-RR8Ua41D9SXymiPuabOnIab3byu8DR63rOfdeTaQpy4=";
> +  npmDepsHash = "sha256-IJ5JVz9hHu3NOzFJAyzfhsMfPQgYQGntDEDuBMI/iZc=";
>  
>    postPatch = ''
>      ln -s ${bw_web_builds}/{patches,resources} ..

Good idea. My PR got also accepted, so with the next update it doesn't matter anymore.
