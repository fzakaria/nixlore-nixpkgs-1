From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 08:27:36 +0000
Message-ID: <400157.rc2052127913@nixpkgs.nixlore.dev>
In-Reply-To: <400157.patch.562172f0bad1@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.patch.562172f0bad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052127913
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dleyna-core/package.nix b/pkgs/by-name/dl/dleyna-core/package.nix
> @@ -1,53 +0,0 @@
> [...]
> -
> -  nativeBuildInputs = [
> -    meson
> -    ninja
> -    pkg-config
> -  ];
> -
> -  propagatedBuildInputs = [

All three components have `Requires: gupnp-1.2 >=  1.2.0, glib-2.0 >=  2.28` in the pkg-config files. So they should be still propagated.
