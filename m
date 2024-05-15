From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Wed, 15 May 2024 13:17:26 +0000
Message-ID: <309064.rc1601631570@nixpkgs.nixlore.dev>
In-Reply-To: <309064.patch.d9a096606cf6@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.patch.d9a096606cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1601631570
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2646,8 +2646,6 @@ with pkgs;
>      inherit (darwin.apple_sdk_11_0.frameworks) AudioUnit Carbon Cocoa;
>    };
>  
> -  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation { };
> -

Excellent!
