From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] luaPackages, vimPlugins: update on 2024-10-24
Date: Tue, 22 Oct 2024 19:22:14 +0000
Message-ID: <350532.c2430069188@nixpkgs.nixlore.dev>
In-Reply-To: <350532@nixpkgs.nixlore.dev>
References: <350532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350532#issuecomment-2430069188
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl failure:
```bash
> _addToLuaPath called for dir /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
┃        > _addToLuaPath called for dir /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
┃        > _addToLuaPath called for dir /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
┃        > _addToLuaPath called for dir /nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0
┃        > /nix/store/vh9fsdhgxcnab2qk7vdp2palkkn6j3cp-gcc-wrapper-13.3.0 already parsed
┃        > _addToLuaPath called for dir /nix/store/l7n97992gd5piaw8phkxzsz176gfk1yj-binutils-wrapper-2.43.1
┃        > /nix/store/l7n97992gd5piaw8phkxzsz176gfk1yj-binutils-wrapper-2.43.1 already parsed
┃        > _addToLuaPath called for dir /nix/store/62whdc5rdjhscxhflsi07f6r0niw7c4h-lua5.4-argparse-0.7.1-1
┃        > /nix/store/62whdc5rdjhscxhflsi07f6r0niw7c4h-lua5.4-argparse-0.7.1-1 already parsed
┃        > _addToLuaPath called for dir /nix/store/wrrqc20j41zd7s9b284xqrmhlvz770yd-lua5.4-compat53-0.14.3-1
┃        > /nix/store/wrrqc20j41zd7s9b284xqrmhlvz770yd-lua5.4-compat53-0.14.3-1 already parsed
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/g0iv1f5v80s0ai643bxbv5y5g6hk4zdn-source
┃        > source root is source
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > Running phase: buildPhase
┃        > Running phase: installPhase
┃        > Using dependencies pinned in lockfile: luarocks.lock
┃        > tl 0.24.0-1 is pinned to argparse 0.7.1-1 (not installed)
┃        > Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.4 - no downloader tool available, please install wget or curl in your system
┃        >
┃        > Error: Could not satisfy dependency argparse 0.7.1-1: No results matching query were found for Lua 5.4.
