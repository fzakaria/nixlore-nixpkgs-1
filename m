From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: 0.11.4 -> 1.0.1
Date: Sun, 12 Jan 2025 19:48:58 +0000
Message-ID: <372862.rc1912524338@nixpkgs.nixlore.dev>
In-Reply-To: <372862.patch.e7f45b05ba86@nixpkgs.nixlore.dev>
References: <372862@nixpkgs.nixlore.dev> <372862.patch.e7f45b05ba86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372862#discussion_r1912524338
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
> @@ -64,13 +63,11 @@ stdenv.mkDerivation rec {
>      spdlog
>    ] ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;

```suggestion
  buildInputs = [ gtest ];
```
Did you manage to build this on Linux? CMake errors out with a missing `gtest` error.
