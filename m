From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsd: 1.1.1 -> 1.1.2
Date: Wed, 27 Mar 2024 15:39:46 +0000
Message-ID: <299489.rc1541362620@nixpkgs.nixlore.dev>
In-Reply-To: <299489.patch.67187dfd9884@nixpkgs.nixlore.dev>
References: <299489@nixpkgs.nixlore.dev> <299489.patch.67187dfd9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299489#discussion_r1541362620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lsd/default.nix b/pkgs/tools/misc/lsd/default.nix
> @@ -11,16 +12,23 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-pPCcKEmB1/BS6Q2j1fytwpZa/5KXIJu0ip0Zq97m6uw=";
> +    hash = "sha256-ZMaI0Q/xmYJHWvU4Tha+XVV55zKLukrqkROfBzu/JsQ=";
>    };
>  
> -  cargoHash = "sha256-E0ui9cmuSqUMTkKvNNuEPOVd/gs4O2oW0aPxlyI9qoA=";
> +  cargoPatches = [
> +    (fetchpatch {

```suggestion
    # fix cargo lock file
    (fetchpatch {
```
