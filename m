From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/ca: add support for hashed certificates
Date: Sun, 28 Jul 2024 20:11:33 +0000
Message-ID: <303265.rc1694316734@nixpkgs.nixlore.dev>
In-Reply-To: <303265.patch.6fda2410533d@nixpkgs.nixlore.dev>
References: <303265@nixpkgs.nixlore.dev> <303265.patch.6fda2410533d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303265#discussion_r1694316734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -60,19 +60,21 @@ stdenv.mkDerivation rec {
> [...]
> -  outputs = [ "out" "unbundled" "p11kit" ];
> +  outputs = [ "out" "unbundled" "p11kit" "hashed" ];
>  
>    nativeBuildInputs = [ buildcatrust ];
>  
>    buildPhase = ''
>      mkdir unbundled
> +    mkdir hashed

```suggestion
    mkdir hashed unbundled
```
