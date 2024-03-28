From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espflash: 2.1.0 -> 3.0.0
Date: Thu, 28 Mar 2024 10:11:45 +0000
Message-ID: <295595.rc1542645786@nixpkgs.nixlore.dev>
In-Reply-To: <295595.patch.495212307ee5@nixpkgs.nixlore.dev>
References: <295595@nixpkgs.nixlore.dev> <295595.patch.495212307ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295595#discussion_r1542645786
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espflash/package.nix b/pkgs/by-name/es/espflash/package.nix
> @@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
>      SystemConfiguration

Some frameworks may be missing on aarch64-darwin. Is the package known to build on Darwin before?
