From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nf-test: ensure makeWrapper is restricted to nativeBuildInputs
Date: Wed, 02 Oct 2024 15:37:02 +0000
Message-ID: <341532.rc1784795151@nixpkgs.nixlore.dev>
In-Reply-To: <341532.patch.f75a55389b1d@nixpkgs.nixlore.dev>
References: <341532@nixpkgs.nixlore.dev> <341532.patch.f75a55389b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341532#discussion_r1784795151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nf-test/package.nix b/pkgs/by-name/nf/nf-test/package.nix
> @@ -18,14 +18,7 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = [
> -    makeWrapper
> -  ];
> -
> -  nativeBuildInputs = [
> -    nextflow
> -  ];

The committer who allowed this to enter should be punished! (@nbraud who merged https://github.com/NixOS/nixpkgs/pull/308756 , not @rollf ).
