From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tkdiff: trigger redraw when inline recursive diff requested
Date: Tue, 31 Oct 2023 17:53:33 +0000
Message-ID: <264533.rc1377978990@nixpkgs.nixlore.dev>
In-Reply-To: <264533.patch.3d8ba076a53f@nixpkgs.nixlore.dev>
References: <264533@nixpkgs.nixlore.dev> <264533.patch.3d8ba076a53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264533#discussion_r1377978990
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkdiff/package.nix b/pkgs/by-name/tk/tkdiff/package.nix
> @@ -1,17 +1,27 @@
>  { diffutils, fetchzip, lib, makeBinaryWrapper, stdenv, tk }:
>  
> -stdenv.mkDerivation (finalAttrs: {

This change is unrelated, please revert. Also there isn't really a good reason to remove this.
