From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Tue, 31 Dec 2024 02:20:33 +0000
Message-ID: <367552.rc1899883267@nixpkgs.nixlore.dev>
In-Reply-To: <367552.patch.e39a2999310d@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.patch.e39a2999310d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1899883267
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
> @@ -22,15 +22,16 @@
> [...]
>    wrapperDir ? "/run/wrappers/bin",
> +  gitUpdater,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gpu-screen-recorder";
> -  version = "4.2.3";
> +  version = "4.3.5";

```suggestion
  version = "5.0.0";
```
