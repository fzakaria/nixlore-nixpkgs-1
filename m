From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dive: add patch to fix scrolling
Date: Thu, 02 May 2024 12:05:09 +0000
Message-ID: <308509.rc1587525091@nixpkgs.nixlore.dev>
In-Reply-To: <308509.patch.eddd6116d744@nixpkgs.nixlore.dev>
References: <308509@nixpkgs.nixlore.dev> <308509.patch.eddd6116d744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308509#discussion_r1587525091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dive/default.nix b/pkgs/development/tools/dive/default.nix
> @@ -25,6 +24,7 @@ buildGoModule rec {
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = lib.optionals stdenv.isLinux [ btrfs-progs gpgme lvm2 ];
> +  patches = [ ./scrolling.patch ];

We cannot fetch the individual commits from https://github.com/wagoodman/dive/pull/478/commits ?
