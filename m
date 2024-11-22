From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qualisys-cpp-sdk: init at 2024.2
Date: Fri, 22 Nov 2024 18:58:55 +0000
Message-ID: <354254.rc1854508997@nixpkgs.nixlore.dev>
In-Reply-To: <354254.rc1853747000@nixpkgs.nixlore.dev>
References: <354254@nixpkgs.nixlore.dev> <354254.rc1853747000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354254#discussion_r1854508997
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qualisys-cpp-sdk/package.nix b/pkgs/by-name/qu/qualisys-cpp-sdk/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchpatch,
> +  lib,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "qualisys-cpp-sdk";
> +  version = "2024.2";

This is the tag of the release: https://github.com/qualisys/qualisys_cpp_sdk/releases/tag/rt_protocol_1.25

I guess they have both internal protocol version numbers (1.25) and marketing version numbers (2024.2) synchronized in some ways.
