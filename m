From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin/jellyfin-web: 10.8.13 -> 10.9.1
Date: Sun, 12 May 2024 11:46:15 +0000
Message-ID: <310932.c2106218864@nixpkgs.nixlore.dev>
In-Reply-To: <310932@nixpkgs.nixlore.dev>
References: <310932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310932#issuecomment-2106218864
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the relevant logs for darwin:
```
npm ERR! code 1
npm ERR! path /private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas
npm ERR! command failed
npm ERR! command sh -c node-pre-gyp install --fallback-to-build --update-binary
npm ERR! make: Entering directory '/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/build'
npm ERR!   SOLINK_MODULE(target) Release/canvas-postbuild.node
npm ERR!   CXX(target) Release/obj.target/canvas/src/backend/Backend.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/backend/ImageBackend.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/backend/PdfBackend.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/backend/SvgBackend.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/bmp/BMPParser.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/Backends.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/Canvas.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/CanvasGradient.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/CanvasPattern.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/CanvasRenderingContext2d.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/closure.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/color.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/Image.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/ImageData.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/init.o
npm ERR!   CXX(target) Release/obj.target/canvas/src/register_font.o
npm ERR! make: Leaving directory '/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/build'
npm ERR! Failed to execute '/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/bin/node /nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/build/Release --napi_version=9 -->
npm ERR! node-pre-gyp info it worked if it ends with ok
npm ERR! node-pre-gyp info using node-pre-gyp@1.0.10
npm ERR! node-pre-gyp info using node@20.12.2 | darwin | arm64
npm ERR! node-pre-gyp http GET https://github.com/Automattic/node-canvas/releases/download/v2.11.2/canvas-v2.11.2-node-v115-darwin-unknown-arm64.tar.gz
npm ERR! node-pre-gyp ERR! install request to https://github.com/Automattic/node-canvas/releases/download/v2.11.2/canvas-v2.11.2-node-v115-darwin-unknown-arm64.tar.gz failed, reason: getaddrinfo ENOTFOUND github.com 
npm ERR! node-pre-gyp WARN Pre-built binaries not installable for canvas@2.11.2 and node@20.12.2 (node-v115 ABI, unknown) (falling back to source compile with node-gyp) 
npm ERR! node-pre-gyp WARN Hit error request to https://github.com/Automattic/node-canvas/releases/download/v2.11.2/canvas-v2.11.2-node-v115-darwin-unknown-arm64.tar.gz failed, reason: getaddrinfo ENOTFOUND github.com 
npm ERR! gyp info it worked if it ends with ok
npm ERR! gyp info using node-gyp@10.0.1
npm ERR! gyp info using node@20.12.2 | darwin | arm64
npm ERR! gyp info ok 
npm ERR! gyp info it worked if it ends with ok
npm ERR! gyp info using node-gyp@10.0.1
npm ERR! gyp info using node@20.12.2 | darwin | arm64
npm ERR! gyp info find Python using Python version 3.11.9 found at "/nix/store/mqdc5233rdz150n1crdyl2cirpa7b6qg-python3-3.11.9/bin/python3"
npm ERR! gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/9xxrz0qiz9fdgqzyss53bhdz9ibzxp72-nodejs-20.12.2-source/include/node/config.gypi'
npm ERR! gyp info spawn /nix/store/mqdc5233rdz150n1crdyl2cirpa7b6qg-python3-3.11.9/bin/python3
npm ERR! gyp info spawn args [
npm ERR! gyp info spawn args '/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
npm ERR! gyp info spawn args 'binding.gyp',
npm ERR! gyp info spawn args '-f',
npm ERR! gyp info spawn args 'make',
npm ERR! gyp info spawn args '-I',
npm ERR! gyp info spawn args '/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/build/config.gypi',
npm ERR! gyp info spawn args '-I',
npm ERR! gyp info spawn args '/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
npm ERR! gyp info spawn args '-I',
npm ERR! gyp info spawn args '/nix/store/9xxrz0qiz9fdgqzyss53bhdz9ibzxp72-nodejs-20.12.2-source/common.gypi',
npm ERR! gyp info spawn args '-Dlibrary=shared_library',
npm ERR! gyp info spawn args '-Dvisibility=default',
npm ERR! gyp info spawn args '-Dnode_root_dir=/nix/store/9xxrz0qiz9fdgqzyss53bhdz9ibzxp72-nodejs-20.12.2-source',
npm ERR! gyp info spawn args '-Dnode_gyp_dir=/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp',
npm ERR! gyp info spawn args '-Dnode_lib_file=/nix/store/9xxrz0qiz9fdgqzyss53bhdz9ibzxp72-nodejs-20.12.2-source/$(Configuration)/node.lib',
npm ERR! gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas',
npm ERR! gyp info spawn args '-Dnode_engine=v8',
npm ERR! gyp info spawn args '--depth=.',
npm ERR! gyp info spawn args '--no-parallel',
npm ERR! gyp info spawn args '--generator-output',
npm ERR! gyp info spawn args 'build',
npm ERR! gyp info spawn args '-Goutput_dir=.'
npm ERR! gyp info spawn args ]
npm ERR! gyp info ok 
npm ERR! gyp info it worked if it ends with ok
npm ERR! gyp info using node-gyp@10.0.1
npm ERR! gyp info using node@20.12.2 | darwin | arm64
npm ERR! gyp info spawn make
npm ERR! gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
npm ERR! In file included from ../src/backend/Backend.cc:1:
npm ERR! ../src/backend/Backend.h:60:14: warning: private field 'backend' is not used [-Wunused-private-field]
npm ERR!     Backend* backend;
npm ERR!              ^
npm ERR! 1 warning generated.
npm ERR! ../src/CanvasRenderingContext2d.cc:2500:11: warning: enumeration values 'TEXT_ALIGNMENT_START' and 'TEXT_ALIGNMENT_LEFT' not handled in switch [-Wswitch]
npm ERR!   switch (state->textAlignment) {
npm ERR!           ^~~~~~~~~~~~~~~~~~~~
npm ERR! 1 warning generated.
npm ERR! ../src/Image.cc:15:22: warning: unused variable 'canvas_max_side' [-Wunused-const-variable]
npm ERR! static constexpr int canvas_max_side = (1 << 15) - 1;
npm ERR!                      ^
npm ERR! 1 warning generated.
npm ERR! ../src/register_font.cc:9:10: fatal error: 'CoreText/CoreText.h' file not found
npm ERR! #include <CoreText/CoreText.h>
npm ERR!          ^~~~~~~~~~~~~~~~~~~~~
npm ERR! 1 error generated.
npm ERR! make: *** [canvas.target.mk:155: Release/obj.target/canvas/src/register_font.o] Error 1
npm ERR! gyp ERR! build error 
npm ERR! gyp ERR! stack Error: `make` failed with exit code: 2
npm ERR! gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
npm ERR! gyp ERR! System Darwin 23.4.0
npm ERR! gyp ERR! command "/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/bin/node" "/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--update-binary" "--module=/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/build/Release/canvas.node" "--module_name=canvas" "--module_path=/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/build/Release" "--na>
npm ERR! gyp ERR! cwd /private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas
npm ERR! gyp ERR! node -v v20.12.2
npm ERR! gyp ERR! node-gyp -v v10.0.1
npm ERR! gyp ERR! not ok 
npm ERR! node-pre-gyp ERR! build error 
npm ERR! node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/bin/node /nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas/bu>
npm ERR! node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm ERR! node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:518:28)
npm ERR! node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1105:16)
npm ERR! node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm ERR! node-pre-gyp ERR! System Darwin 23.4.0
npm ERR! node-pre-gyp ERR! command "/nix/store/844n9zrm2sindml9hvla57shgwavwyjn-nodejs-20.12.2/bin/node" "/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/.bin/node-pre-gyp" "install" "--fallback-to-build" "--update-binary"
npm ERR! node-pre-gyp ERR! cwd /private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas
npm ERR! node-pre-gyp ERR! node -v v20.12.2
npm ERR! node-pre-gyp ERR! node-pre-gyp -v v1.0.10
npm ERR! node-pre-gyp ERR! not ok

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/ybvvzd1bi4snnpsln9s2qxfjiwg7qav7-jellyfin-web-10.9.0-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
It looks like it is missing `CoreText.h`:
```
../src/register_font.cc:9:10: fatal error: 'CoreText/CoreText.h' file not found
```
