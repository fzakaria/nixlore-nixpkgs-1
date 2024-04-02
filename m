From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etlegacy: enable builds on darwin
Date: Tue, 02 Apr 2024 15:17:46 +0000
Message-ID: <300770.c2032343077@nixpkgs.nixlore.dev>
In-Reply-To: <300770@nixpkgs.nixlore.dev>
References: <300770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300770#issuecomment-2032343077
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-- Found Freetype: /nix/store/bg9yb9iyngvj650xcj24n48b4w3snv7r-freetype-2.13.2/lib/libfreetype.dylib (found version "2.13.2")
-- Found ZLIB: /nix/store/70mv2nxp9ga0ddfbwy60g6bkfs8saza5-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")
-- Found PNG: /nix/store/0rabb9y50v1qlfq9w5gws9wkzwqsagv4-libpng-apng-1.6.43/lib/libpng.dylib (found version "1.6.43")
-- Found OpenAL: /nix/store/jb0x7jzs7z4pn0jr1jd5j9lkvlzg4qmr-openal-soft-1.23.1/lib/libopenal.dylib (Required is at least version "1.14")
-- Found Vorbis: /nix/store/zp3vyyscb1q0hlw7w4ms4nzz5y5d9zrb-libogg-1.3.5-dev/include
-- Found Theora: /nix/store/injiqy2x6isfhappqf8v6k44ssrhbggw-libtheora-1.1.1/lib/libtheora.dylib
-- Found CURL: /nix/store/5pmn51h74sqs0habggbf1cjwqyqxqavb-curl-8.6.0/lib/libcurl.dylib (found version "8.6.0")
-- Using system provided SSL
-- Found SQLite3: /nix/store/mld8n4ifg5rp5ig27w23nvj3sk9jqyjl-sqlite-3.45.2/lib/libsqlite3.dylib (found version "3.45.2")
-- Found Lua: /nix/store/0h82nxwbz40w2vpwpy2zyd8is6p2jxva-lua-5.4.6/lib/liblua.dylib (found suitable version "5.4.6", minimum required is "5.4")
-- Found ZLIB: /nix/store/70mv2nxp9ga0ddfbwy60g6bkfs8saza5-zlib-1.3.1/lib/libz.dylib (found suitable version "1.3.1", minimum required is "1.2.8")
-- Found MiniZip: /nix/store/m5w6xvaqvgfiknwb24j9ph5f75vywpyp-minizip-1.3.1/lib/libminizip.dylib
CMake Error at cmake/ETLSetupFeatures.cmake:393 (target_compile_definitions):
  target_compile_definitions may only set INTERFACE properties on INTERFACE
  targets
Call Stack (most recent call first):
  CMakeLists.txt:180 (include)


-- Building renderers: opengl1
Only one renderer is being built, dynamic libraries is not necessary
-- Will build dynamic renderer libraries
-- Looking for pow in m
-- Looking for pow in m - found
-- Performing Test i386Supported
-- Performing Test i386Supported - Success
-- Performing Test x86_64Supported
-- Performing Test x86_64Supported - Success
-- Performing Test arm64Supported
-- Performing Test arm64Supported - Success
-- Only doing MacOS x86_64 bit build
-- ***********************************************************
-- Genuine W:ET files are not copied - ET: Legacy won't start!
-- In order to start the game, copy the pak0-2.pk3 asset files
-- to lib/etlegacy/etmain
-- ***********************************************************
-- Configuring incomplete, errors occurred!
