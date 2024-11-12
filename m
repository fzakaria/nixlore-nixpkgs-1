From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3: 4.23 -> 4.24
Date: Tue, 12 Nov 2024 15:31:48 +0000
Message-ID: <355441.rc1838312204@nixpkgs.nixlore.dev>
In-Reply-To: <355441.patch.edb5aee09b39@nixpkgs.nixlore.dev>
References: <355441@nixpkgs.nixlore.dev> <355441.patch.edb5aee09b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355441#discussion_r1838312204
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -1,40 +1,98 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "i3";
> -  version = "4.23";
> +  version = "4.24";
>  
>    src = fetchurl {
> -    url = "https://i3wm.org/downloads/${pname}-${version}.tar.xz";

Can we fetch from the github repo I wonder.

This has an advantage of nix-update working properly.
