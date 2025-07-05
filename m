From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Sat, 05 Jul 2025 16:42:46 +0000
Message-ID: <422562.rc2187445123@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2187445123
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -99,7 +101,7 @@ stdenv.mkDerivation rec {
>      SDL2
>      boost
>      bullet'
> -    ffmpeg_6
> +    ffmpeg

```suggestion
    ffmpeg
    qttools
```
