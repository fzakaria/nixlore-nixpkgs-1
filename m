From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.8.2 -> 0.9.1, libaom: remove butteraugli support
Date: Sun, 21 Jan 2024 07:42:44 +0000
Message-ID: <282472.rc1460741234@nixpkgs.nixlore.dev>
In-Reply-To: <282472.patch.15a8cd49df44@nixpkgs.nixlore.dev>
References: <282472@nixpkgs.nixlore.dev> <282472.patch.15a8cd49df44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282472#discussion_r1460741234
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchzip, yasm, perl, cmake, pkg-config, python3
> -, enableButteraugli ? true, libjxl
> +, libjxl

libjxl is as far as I know only used for butteraugli, (and is as of now unused in the actual package). So `libjxl` should be removed as well
