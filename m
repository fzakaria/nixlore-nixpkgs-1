From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etlegacy: enable builds on darwin
Date: Tue, 02 Apr 2024 16:02:25 +0000
Message-ID: <300770.c2032455316@nixpkgs.nixlore.dev>
In-Reply-To: <300770@nixpkgs.nixlore.dev>
References: <300770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300770#issuecomment-2032455316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue on `x86_64-darwin`:

```
-- Found JPEGTURBO: /nix/store/7p09icmdx67gk6in2pi98gppdvjmdx68-libjpeg-turbo-3.0.2/lib/libjpeg.dylib (found version "3.0.2") 
-- Looking for jpeg_mem_src
-- Looking for jpeg_mem_src - found
-- Found Freetype: /nix/store/0v6yb8s8fyibyln0i9f6bngbk1p7yrdm-freetype-2.13.2/lib/libfreetype.dylib (found version "2.13.2") 
-- Found ZLIB: /nix/store/6hh1bjcjli8svc1avzsg1bln3qnm4ggh-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")  
-- Found PNG: /nix/store/k9xdlipmklxqp5b6b2bdp0nxbi263njh-libpng-apng-1.6.40/lib/libpng.dylib (found version "1.6.40") 
-- Found OpenAL: /nix/store/0bdra0fyqz233mylwyvx8dgqxbqwqvpj-openal-soft-1.23.1/lib/libopenal.dylib (Required is at least version "1.14") 
-- Found Vorbis: /nix/store/l6bgi43qvsnv51c9n6zwnqrbh3sjdm5c-libogg-1.3.5-dev/include  
-- Found Theora: /nix/store/w3p1s2d2isan0zl8lz1fvc32aavb0fd6-libtheora-1.1.1/lib/libtheora.dylib  
-- Found CURL: /nix/store/80drnig76nwvgdalggrajwfhzg08wr88-curl-8.6.0/lib/libcurl.dylib (found version "8.6.0")  
-- Using system provided SSL
-- Found SQLite3: /nix/store/0k8nxapydyxf077aqskq20xk4m0d7rl5-sqlite-3.45.1/lib/libsqlite3.dylib (found version "3.45.1") 
-- Found Lua: /nix/store/4yvhllr3rhp081ldgapfx0rpsinbckar-lua-5.4.6/lib/liblua.dylib (found suitable version "5.4.6", minimum required is "5.4") 
-- Found ZLIB: /nix/store/6hh1bjcjli8svc1avzsg1bln3qnm4ggh-zlib-1.3.1/lib/libz.dylib (found suitable version "1.3.1", minimum required is "1.2.8")  
-- Found MiniZip: /nix/store/14hqf924xh7i483wbvk473m4xw9y9zav-minizip-1.3.1/lib/libminizip.dylib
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
