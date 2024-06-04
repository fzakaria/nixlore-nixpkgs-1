From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_7: 7.0 -> 7.0.1
Date: Tue, 04 Jun 2024 04:27:15 +0000
Message-ID: <316998.rc1625326045@nixpkgs.nixlore.dev>
In-Reply-To: <316998.rc1625325624@nixpkgs.nixlore.dev>
References: <316998@nixpkgs.nixlore.dev> <316998.rc1625325624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316998#discussion_r1625326045
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -464,14 +464,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ])
> -    ++ (lib.optionals (lib.versionAtLeast version "7.0") [
> -      {
> -        # Will likely be obsolete in >7.0
> -        name = "fate_avoid_dependency_on_samples";
> -        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/7b7b7819bd21cc92ac07f6696b0e7f26fa8f9834";
> -        hash = "sha256-TKI289XqtG86Sj9s7mVYvmkjAuRXeK+2cYYEDkg6u6I=";
> -      }

Result of `nixpkgs-review pr 316998` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- handbrake

  21 packages built:

- ffmpeg_7
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffmpeg_7-headless
- ffmpeg_7-headless.bin
- ffmpeg_7-headless.data
- ffmpeg_7-headless.dev
- ffmpeg_7-headless.doc
- ffmpeg_7-headless.lib
- ffmpeg_7-headless.man
- ffmpeg_7.bin
- ffmpeg_7.data
- ffmpeg_7.dev
- ffmpeg_7.doc
- ffmpeg_7.lib
- ffmpeg_7.man
