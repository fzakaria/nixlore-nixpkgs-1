From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factoriolab: 3.12.0 -> 3.12.1
Date: Fri, 21 Mar 2025 02:54:54 +0000
Message-ID: <391047.c2742122726@nixpkgs.nixlore.dev>
In-Reply-To: <391047@nixpkgs.nixlore.dev>
References: <391047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391047#issuecomment-2742122726
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391047`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- factoriolab

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- factoriolab

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- factoriolab

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- factoriolab
```bash
 npm error path /private/tmp/nix-build-factoriolab-3.12.1.drv-0/source/node_modules/fast-average-color-node/node_modules/sharp
factoriolab-x86_64-darwin> npm error command failed
factoriolab-x86_64-darwin> npm error command sh -c (node install/libvips && node install/dll-copy && prebuild-install) || (node install/can-compile && node-gyp rebuild && node install/dll-copy)
factoriolab-x86_64-darwin> npm error sharp: Detected globally-installed libvips v8.16.0
factoriolab-x86_64-darwin> npm error sharp: Building from source via node-gyp
factoriolab-x86_64-darwin> npm error make: Entering directory '/private/tmp/nix-build-factoriolab-3.12.1.drv-0/source/node_modules/fast-average-color-node/node_modules/sharp/build'
factoriolab-x86_64-darwin> npm error   CC(target) Release/obj.target/nothing/../../../node-addon-api/nothing.o
factoriolab-x86_64-darwin> npm error   LIBTOOL-STATIC Release/nothing.a
factoriolab-x86_64-darwin> npm error make: Leaving directory '/private/tmp/nix-build-factoriolab-3.12.1.drv-0/source/node_modules/fast-average-color-node/node_modules/sharp/build'
factoriolab-x86_64-darwin> npm error gyp info it worked if it ends with ok
factoriolab-x86_64-darwin> npm error gyp info using node-gyp@11.0.0
factoriolab-x86_64-darwin> npm error gyp info using node@22.14.0 | darwin | x64
factoriolab-x86_64-darwin> npm error gyp info find Python using Python version 3.12.9 found at "/nix/store/2gr2skg3m0hagibhmhn8fwpvgkg2a3sn-python3-3.12.9/bin/python3"
factoriolab-x86_64-darwin> npm error gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/w87928qb9xq0p4lw7a353cj35hh6116p-nodejs-22.14.0-source/include/node/config.gypi'
factoriolab-x86_64-darwin> npm error gyp info spawn /nix/store/2gr2skg3m0hagibhmhn8fwpvgkg2a3sn-python3-3.12.9/bin/python3
factoriolab-x86_64-darwin> npm error gyp info spawn args [
factoriolab-x86_64-darwin> npm error gyp info spawn args '/nix/store/8b56xv3fa7v0w0kpr2yvkxq6cb2kknd0-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
factoriolab-x86_64-darwin> npm error gyp info spawn args 'binding.gyp',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-f',
factoriolab-x86_64-darwin> npm error gyp info spawn args 'make',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-I',
factoriolab-x86_64-darwin> npm error gyp info spawn args '/private/tmp/nix-build-factoriolab-3.12.1.drv-0/source/node_modules/fast-average-color-node/node_modules/sharp/build/config.gypi',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-I',
factoriolab-x86_64-darwin> npm error gyp info spawn args '/nix/store/8b56xv3fa7v0w0kpr2yvkxq6cb2kknd0-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-I',
factoriolab-x86_64-darwin> npm error gyp info spawn args '/nix/store/w87928qb9xq0p4lw7a353cj35hh6116p-nodejs-22.14.0-source/common.gypi',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-Dlibrary=shared_library',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-Dvisibility=default',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-Dnode_root_dir=/nix/store/w87928qb9xq0p4lw7a353cj35hh6116p-nodejs-22.14.0-source',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/8b56xv3fa7v0w0kpr2yvkxq6cb2kknd0-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-Dnode_lib_file=/nix/store/w87928qb9xq0p4lw7a353cj35hh6116p-nodejs-22.14.0-source/$(Configuration)/node.lib',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-factoriolab-3.12.1.drv-0/source/node_modules/fast-average-color-node/node_modules/sharp',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-Dnode_engine=v8',
factoriolab-x86_64-darwin> npm error gyp info spawn args '--depth=.',
factoriolab-x86_64-darwin> npm error gyp info spawn args '--no-parallel',
factoriolab-x86_64-darwin> npm error gyp info spawn args '--generator-output',
factoriolab-x86_64-darwin> npm error gyp info spawn args 'build',
factoriolab-x86_64-darwin> npm error gyp info spawn args '-Goutput_dir=.'
factoriolab-x86_64-darwin> npm error gyp info spawn args ]
factoriolab-x86_64-darwin> npm error <string>:108: SyntaxWarning: invalid escape sequence '\/'
factoriolab-x86_64-darwin> npm error gyp info spawn make
factoriolab-x86_64-darwin> npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
factoriolab-x86_64-darwin> npm error sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
factoriolab-x86_64-darwin> npm error make: *** [../../../node-addon-api/nothing.target.mk:157: Release/nothing.a] Error 126
factoriolab-x86_64-darwin> npm error gyp ERR! build error
factoriolab-x86_64-darwin> npm error gyp ERR! stack Error: `make` failed with exit code: 2
factoriolab-x86_64-darwin> npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/8b56xv3fa7v0w0kpr2yvkxq6cb2kknd0-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
factoriolab-x86_64-darwin> npm error gyp ERR! System Darwin 24.3.0
factoriolab-x86_64-darwin> npm error gyp ERR! command "/nix/store/8b56xv3fa7v0w0kpr2yvkxq6cb2kknd0-nodejs-22.14.0/bin/node" "/nix/store/8b56xv3fa7v0w0kpr2yvkxq6cb2kknd0-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
factoriolab-x86_64-darwin> npm error gyp ERR! cwd /private/tmp/nix-build-factoriolab-3.12.1.drv-0/source/node_modules/fast-average-color-node/node_modules/sharp
factoriolab-x86_64-darwin> npm error gyp ERR! node -v v22.14.0
factoriolab-x86_64-darwin> npm error gyp ERR! node-gyp -v v11.0.0
factoriolab-x86_64-darwin> npm error gyp ERR! not ok
