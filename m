From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 5.22.0 -> 6.0.1
Date: Fri, 06 Dec 2024 14:54:01 +0000
Message-ID: <359944.rc1873465863@nixpkgs.nixlore.dev>
In-Reply-To: <359944.patch.733c49cda479@nixpkgs.nixlore.dev>
References: <359944@nixpkgs.nixlore.dev> <359944.patch.733c49cda479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359944#discussion_r1873465863
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
>      lockFile = ./Cargo.lock;

Could you change this to use `fetchCargoVendor` that was introduced in https://github.com/NixOS/nixpkgs/pull/349360
