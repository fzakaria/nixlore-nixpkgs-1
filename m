From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-cli: 3.1.3 -> 3.2.0
Date: Sat, 11 Jan 2025 17:20:51 +0000
Message-ID: <372854.c2585348027@nixpkgs.nixlore.dev>
In-Reply-To: <372854@nixpkgs.nixlore.dev>
References: <372854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372854#issuecomment-2585348027
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: builder for '/nix/store/rshnqm5lsn8jlag79dspwzh13q2d89h0-ares-cli-3.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp',
       > npm error gyp info spawn args '-Dnode_lib_file=/nix/store/60d10k87c87101s0j6r4q8cdsc8v6lav-nodejs-22.11.0-source/$(Configuration)/node.lib',
       > npm error gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-ares-cli-3.2.0.drv-0/source/node_modules/cpu-features',
       > npm error gyp info spawn args '-Dnode_engine=v8',
       > npm error gyp info spawn args '--depth=.',
       > npm error gyp info spawn args '--no-parallel',
       > npm error gyp info spawn args '--generator-output',
       > npm error gyp info spawn args 'build',
       > npm error gyp info spawn args '-Goutput_dir=.'
       > npm error gyp info spawn args ]
       > npm error gyp info spawn make
       > npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
       > npm error sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
       > npm error make: *** [deps/cpu_features/cpu_features.target.mk:182: Release/cpu_features.a] Error 126
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
       > npm error gyp ERR! System Darwin 24.2.0
       > npm error gyp ERR! command "/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0/bin/node" "/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /private/tmp/nix-build-ares-cli-3.2.0.drv-0/source/node_modules/cpu-features
       > npm error gyp ERR! node -v v22.11.0
       > npm error gyp ERR! node-gyp -v v10.2.0
       > npm error gyp ERR! not ok
       > npm error Log files were not written due to an error writing to the directory: /nix/store/6nk2pyajsdrwwakqcizjhj3vpil2xzv4-ares-cli-3.2.0-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
