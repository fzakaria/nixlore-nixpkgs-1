From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.52 -> 1.14.53
Date: Tue, 08 Oct 2024 00:07:57 +0000
Message-ID: <347161.rc1791021288@nixpkgs.nixlore.dev>
In-Reply-To: <347161.patch.d9c6ee2f171a@nixpkgs.nixlore.dev>
References: <347161@nixpkgs.nixlore.dev> <347161.patch.d9c6ee2f171a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347161#discussion_r1791021288
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsf/default.nix b/pkgs/development/libraries/libgsf/default.nix
> @@ -29,17 +28,9 @@ stdenv.mkDerivation rec {
> [...]
> -    hash = "sha256-uSi2/pZiST07YutU8SHNoY2LifEQhohQeyaH9spyG2s=";
> +    hash = "sha256-vC/6QEoV6FvFxQ0YlMkBbTmAtqbkvgZf+9BU8epi8yo=";
>    };
>  
> -  patches = [
> -    # Fixes building when nanohttp is not enabled in libxml2, which is the default since libxml2 2.13.
> -    (fetchpatch2 {
> -      url = "https://gitlab.gnome.org/GNOME/libgsf/-/commit/5d4bb55095d3d6ef793c1908a88504183e28644c.diff";

Commit is part of 1.14.53 release
