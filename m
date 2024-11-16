From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: stdenv.is -> stdenv.hostPlatform.is
Date: Sat, 16 Nov 2024 05:19:00 +0000
Message-ID: <356363.rc1844911716@nixpkgs.nixlore.dev>
In-Reply-To: <356363.patch.be7db8aa6214@nixpkgs.nixlore.dev>
References: <356363@nixpkgs.nixlore.dev> <356363.patch.be7db8aa6214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356363#discussion_r1844911716
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arti/package.nix b/pkgs/by-name/ar/arti/package.nix
> @@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs =
>      [ sqlite ]
> -    ++ lib.optionals stdenv.isLinux [ openssl ]

These sneaked back in https://github.com/NixOS/nixpkgs/commit/5136e375f2e764f7d11ec87455ca05498f723af8 lol
