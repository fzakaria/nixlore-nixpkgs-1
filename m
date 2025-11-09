From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Sun, 09 Nov 2025 07:06:39 +0000
Message-ID: <420002.rc2507648984@nixpkgs.nixlore.dev>
In-Reply-To: <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2507648984
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -33,15 +28,10 @@ stdenv.mkDerivation rec {
>      copyDesktopItems
>    ];
>  
> -  runtimeLibs = lib.makeLibraryPath (
> +  env.runtimeLibs = lib.makeLibraryPath (

Why?

```suggestion
  runtimeLibs = lib.makeLibraryPath (
```
