From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swww: 0.10.0-unstable-2025-05-27 -> 0.10.1
Date: Sun, 01 Jun 2025 00:36:40 +0000
Message-ID: <412629.rc2118480531@nixpkgs.nixlore.dev>
In-Reply-To: <412629.rc2117915992@nixpkgs.nixlore.dev>
References: <412629@nixpkgs.nixlore.dev> <412629.rc2117915992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412629#discussion_r2118480531
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swww/package.nix b/pkgs/by-name/sw/swww/package.nix
> @@ -13,19 +13,17 @@
> [...]
> -  # Fixes build for locating wayland.xml, go back to regular tagged releases at next version bump
> -  # https://codeberg.org/LGFae/waybackend/issues/2
>    src = fetchFromGitHub {
>      owner = "LGFae";
>      repo = "swww";
> -    rev = "800619eb70c0f4293a5b449103f55a0a3cfe2963";
> -    hash = "sha256-zkw1r2mmICkplgXTyN6GckTy0XEBAEoz4H1VQuP8eMU=";
> +    rev = "v${finalAttrs.version}";

Ah missed that one!
