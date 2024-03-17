From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8852au: init at 70bdde2
Date: Sun, 17 Mar 2024 12:39:13 +0000
Message-ID: <279702.rc1527498257@nixpkgs.nixlore.dev>
In-Reply-To: <279702.rc1520504952@nixpkgs.nixlore.dev>
References: <279702@nixpkgs.nixlore.dev> <279702.rc1520504952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279702#discussion_r1527498257
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852au/default.nix b/pkgs/os-specific/linux/rtl8852au/default.nix
> @@ -0,0 +1,53 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, bc, nukeReferences }:
> +
> +stdenv.mkDerivation {
> +  pname = "rtl8852au";
> +  version = "${kernel.version}-unstable-2023-12-29";

On it!
