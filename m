From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-term: unstable-2023-12-26 -> 0-unstable-2024-01-19
Date: Sat, 20 Jan 2024 19:50:39 +0000
Message-ID: <281864.rc1460636326@nixpkgs.nixlore.dev>
In-Reply-To: <281864.patch.2183dc904c92@nixpkgs.nixlore.dev>
References: <281864@nixpkgs.nixlore.dev> <281864.patch.2183dc904c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281864#discussion_r1460636326
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -48,19 +48,16 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  buildInputs = [
> -    libxkbcommon
> -    xorg.libX11
> -    libinput
> -    fontconfig
> -    freetype
> -    wayland
> +  nativeBuildInputs = [ just pkg-config makeBinaryWrapper ];

```suggestion
  nativeBuildInputs = [
    just
    pkg-config
    makeBinaryWrapper
  ];
```
