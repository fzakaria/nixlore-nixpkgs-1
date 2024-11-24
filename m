From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigel-engine: init at 0-unstable-2024-05-26
Date: Sun, 24 Nov 2024 15:50:31 +0000
Message-ID: <358744.rc1855480139@nixpkgs.nixlore.dev>
In-Reply-To: <358744.patch.03a516ee2e33@nixpkgs.nixlore.dev>
References: <358744@nixpkgs.nixlore.dev> <358744.patch.03a516ee2e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358744#discussion_r1855480139
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rigel-engine/package.nix b/pkgs/by-name/ri/rigel-engine/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cmake,
> +  git,
> +  SDL2,
> +  SDL2_mixer,
> +  buildOpenGLES ? false,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

it seems like we don't need the finalAttrs as they are not used.
