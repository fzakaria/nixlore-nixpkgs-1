From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Fri, 19 Apr 2024 06:42:53 +0000
Message-ID: <304761.rc1571902750@nixpkgs.nixlore.dev>
In-Reply-To: <304761.rc1570361465@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev> <304761.rc1570361465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#discussion_r1571902750
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -43,14 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>    ];
>  
> -  cargoRoot = "rust-src";
> -  cargoDeps = rustPlatform.importCargoLock {
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "bindgen-0.64.0" = "sha256-GNG8as33HLRYJGYe0nw6qBzq86aHiGonyynEM7gaEE4=";

Nice, Ofborg eval working with fetchCargoTarball.
As for the update script, is there a script for automatically updating `hash` in `fetchCargoTarball`?
