From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden.webvault: 2024.1.0 -> 2024.1.1
Date: Wed, 17 Jan 2024 06:43:36 +0000
Message-ID: <281425.rc1454727684@nixpkgs.nixlore.dev>
In-Reply-To: <281425.patch.53250e9fe6f0@nixpkgs.nixlore.dev>
References: <281425@nixpkgs.nixlore.dev> <281425.patch.53250e9fe6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281425#discussion_r1454727684
X-GitHub-Login: dotlambda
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

We could also do 
```suggestion
    cp -r ${bw_web_builds}/{patches,resources} ..
```
to fix this.
