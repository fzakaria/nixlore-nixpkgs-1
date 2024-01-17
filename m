From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Wed, 17 Jan 2024 16:00:06 +0000
Message-ID: <277565.rc1455938692@nixpkgs.nixlore.dev>
In-Reply-To: <277565.patch.b3ccaaba994f@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev> <277565.patch.b3ccaaba994f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#discussion_r1455938692
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -20,18 +20,17 @@
> [...]
> -, enableWayland ? true
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +llvmPackages_16.stdenv.mkDerivation (finalAttrs: {
>    pname = "duckstation";
> -  version = "unstable-2023-09-30";
> +  version = "unstable-2024-01-08";

Please follow the "new" unstable version guidelines: https://github.com/NixOS/nixpkgs/blob/640014bd83bd2e50bf0ab6c3460fe0d50bba9f9d/pkgs/README.md#package-naming

```suggestion
  version = "0.1-6232-unstable-2024-01-08";
```
