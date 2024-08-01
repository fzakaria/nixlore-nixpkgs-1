From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Thu, 01 Aug 2024 03:53:07 +0000
Message-ID: <327592.rc1699363984@nixpkgs.nixlore.dev>
In-Reply-To: <327592.rc1697992117@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev> <327592.rc1697992117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#discussion_r1699363984
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -20,27 +19,44 @@
>    xorg,
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {

I'll use `finalAttrs` in that case. The build environment stuff makes sense too but I want to stick to the well known methods for now.

> With let/rec, you have to override version, src, installPhase, postInstall, and maybe meta, with finalAttrs you only have to override version/src

let-in should be added to the [hall of shame](https://nix.dev/guides/best-practices.html) in that case.
