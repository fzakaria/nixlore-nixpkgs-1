From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Sun, 10 Dec 2023 22:28:20 +0000
Message-ID: <273383.rc1421828626@nixpkgs.nixlore.dev>
In-Reply-To: <273383.rc1421815776@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev> <273383.rc1421815776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#discussion_r1421828626
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-rs/package.nix b/pkgs/by-name/wl/wl-gammarelay-rs/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  stdenv,
> +}:
> +rustPlatform.buildRustPackage rec {

There is an RFC https://github.com/NixOS/rfcs/pull/166 to create an official format and formatter. I used the draft formatter from that RFC, so that is probably the closest to the future official formatting.
