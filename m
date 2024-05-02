From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: enable `clad` for automatic differentiation and clean CMake flags
Date: Thu, 02 May 2024 18:08:19 +0000
Message-ID: <308497.rc1588090103@nixpkgs.nixlore.dev>
In-Reply-To: <308497.patch.db942c10c8e8@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev> <308497.patch.db942c10c8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497#discussion_r1588090103
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -151,40 +151,18 @@ stdenv.mkDerivation rec {
>    '';
>  
>    cmakeFlags = [
> -    "-Drpath=ON"

This is probably okay to remove, if it's now default ON on all platforms.
