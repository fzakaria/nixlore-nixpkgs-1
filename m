From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Thu, 27 Feb 2025 13:12:38 +0000
Message-ID: <367552.rc1973557578@nixpkgs.nixlore.dev>
In-Reply-To: <367552.patch.6fe3a6135eb9@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.patch.6fe3a6135eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1973557578
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
> @@ -22,19 +22,19 @@
> [...]
> +  gitUpdater,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation rec {
>    pname = "gpu-screen-recorder";
> -  version = "5.0.0";
> +  version = "5.1.0";

```suggestion
  version = "5.1.3";
```
