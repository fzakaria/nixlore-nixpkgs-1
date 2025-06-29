From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tplay: 0.6.0 -> 0.6.3
Date: Sun, 29 Jun 2025 22:19:47 +0000
Message-ID: <420683.rc2173952766@nixpkgs.nixlore.dev>
In-Reply-To: <420683.rc2173948854@nixpkgs.nixlore.dev>
References: <420683@nixpkgs.nixlore.dev> <420683.rc2173948854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420683#discussion_r2173952766
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -35,20 +36,20 @@ rustPlatform.buildRustPackage rec {
>      rustPlatform.bindgenHook
>      pkg-config
>      clang
> -    ffmpeg
> +    ffmpeg_6

(It's very unlikely it needs to be in all of `nativeBuildInputs`, `buildInputs` and the wrapper, also; not sure what's going on there although it's an existing problem.)
