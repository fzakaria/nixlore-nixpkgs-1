From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: init at 0.4.2
Date: Tue, 05 Mar 2024 00:21:08 +0000
Message-ID: <292948.rc1511970173@nixpkgs.nixlore.dev>
In-Reply-To: <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
References: <292948@nixpkgs.nixlore.dev> <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292948#discussion_r1511970173
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
> @@ -0,0 +1,35 @@
> +{ lib, rustPlatform, fetchFromGitHub, av1an-unwrapped, pkg-config, ffmpeg, nasm
> +, vapoursynth, libaom, rav1e, }:

if you have more packages than can fit on a single line, it is best to just put each on it's own line
```suggestion
{ lib
, rustPlatform
, fetchFromGitHub
, av1an-unwrapped
, pkg-config
, ffmpeg
, nasm
, vapoursynth
, libaom
, rav1e
}:
```
