From: "camerondugan" <camerondugan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] (deprecated) cosmic-player: init at unstable-2024-03-13
Date: Mon, 26 Aug 2024 21:36:36 +0000
Message-ID: <330167.rc1731853995@nixpkgs.nixlore.dev>
In-Reply-To: <330167.patch.b3e691689bbf@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev> <330167.patch.b3e691689bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167#discussion_r1731853995
X-GitHub-Login: camerondugan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +, ffmpeg
> +, llvmPackages
> +, just
> +, pkg-config
> +, libxkbcommon
> +, wayland
> +, xorg
> +}:

```suggestion
{ 
  lib,
  stdenv,
  fetchFromGitHub,
  rustPlatform,
  makeBinaryWrapper,
  alsa-lib,
  cosmic-icons,
  ffmpeg,
  llvmPackages,
  just,
  pkg-config,
  libxkbcommon,
  wayland,
  xorg,
}:
```

Great work, minor formatting
