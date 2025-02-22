From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factoriolab: 3.11.4 -> 3.12.0
Date: Sat, 22 Feb 2025 05:42:51 +0000
Message-ID: <384146.c2676033558@nixpkgs.nixlore.dev>
In-Reply-To: <384146@nixpkgs.nixlore.dev>
References: <384146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384146#issuecomment-2676033558
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> npm error gyp info spawn args '-Dnode_lib_file=/nix/store/h49kn1qib4cjpxcky5b8bzcqvj2yn5b5-nodejs-22.14.0-source/$(Configuration)/node.lib',
       > npm error gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-factoriolab-3.12.0.drv-0/source/node_modules/fast-average-color-node/node_modules/sharp',
       > npm error gyp info spawn args '-Dnode_engine=v8',
       > npm error gyp info spawn args '--depth=.',
       > npm error gyp info spawn args '--no-parallel',
       > npm error gyp info spawn args '--generator-output',
       > npm error gyp info spawn args 'build',
       > npm error gyp info spawn args '-Goutput_dir=.'
       > npm error gyp info spawn args ]
       > npm error <string>:108: SyntaxWarning: invalid escape sequence '\/'
       > npm error gyp info spawn make
       > npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
       > npm error sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
       > npm error make: *** [../../../node-addon-api/nothing.target.mk:157: Release/nothing.a] Error 126
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/91y8h7rysgi5cl8hsj2bmjd00dq2l9pk-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
       > npm error gyp ERR! System Darwin 24.2.0
       > npm error gyp ERR! command "/nix/store/91y8h7rysgi5cl8hsj2bmjd00dq2l9pk-nodejs-22.14.0/bin/node" "/nix/store/91y8h7rysgi5cl8hsj2bmjd00dq2l9pk-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /private/tmp/nix-build-factoriolab-3.12.0.drv-0/source/node_modules/fast-average-color-node/node_modules/sharp
       > npm error gyp ERR! node -v v22.14.0
       > npm error gyp ERR! node-gyp -v v11.0.0
       > npm error gyp ERR! not ok
       > npm error Log files were not written due to an error writing to the directory: /nix/store/sddrsfd4j9xw80nc2bv94szwn6dpp3ss-factoriolab-3.12.0-npm-deps/_logs
```
