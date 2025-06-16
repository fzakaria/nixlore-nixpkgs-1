From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] naja: 0-unstable-2025-01-13 -> 0.1.16; libdwarf-lite: drop
Date: Mon, 16 Jun 2025 13:26:42 +0000
Message-ID: <417226.rc2150010053@nixpkgs.nixlore.dev>
In-Reply-To: <417226.patch.b953f82fdc85@nixpkgs.nixlore.dev>
References: <417226@nixpkgs.nixlore.dev> <417226.patch.b953f82fdc85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417226#discussion_r2150010053
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdwarf-lite/package.nix b/pkgs/by-name/li/libdwarf-lite/package.nix
> @@ -1,39 +0,0 @@
> [...]
> -  lib,
> -  stdenv,
> -  fetchFromGitHub,
> -  cmake,
> -}:
> -stdenv.mkDerivation (finalAttrs: {
> -  pname = "libdwarf-lite";
> -  version = "0.12.0";

Should we add that to `aliases.nix` or do you think it's fine to just drop it without an alias?
