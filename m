From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis-bin: 5.0.5 -> 6.1.0
Date: Thu, 11 Apr 2024 15:44:30 +0000
Message-ID: <303364.rc1561247168@nixpkgs.nixlore.dev>
In-Reply-To: <303364.rc1561244159@nixpkgs.nixlore.dev>
References: <303364@nixpkgs.nixlore.dev> <303364.rc1561244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303364#discussion_r1561247168
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis-bin/package.nix b/pkgs/by-name/oc/ocis-bin/package.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
>        if stdenv.isLinux && stdenv.isAarch64 then
>          "sha256-xRgDNwmRovXbyGQ5sTUw5srsXMBDYyBFMpB9MoXoo+w="

eh, I thought as maintainer it would allow me to simply add new commit..

mediocre /s
