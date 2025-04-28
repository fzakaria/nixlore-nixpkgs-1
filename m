From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 0.2.74 -> 0.2.86
Date: Mon, 28 Apr 2025 21:08:53 +0000
Message-ID: <402610.c2836666305@nixpkgs.nixlore.dev>
In-Reply-To: <402610@nixpkgs.nixlore.dev>
References: <402610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402610#issuecomment-2836666305
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting npm errors i'll have to troubleshoot later.
```bash
claude-code-x86_64-darwin> Validating consistency between /private/tmp/nix-build-claude-code-0.2.86.drv-0/source/package-lock.json and /nix/store/wz1153rixmjcd2b0vhrdp7vvzj6ma823-claude-code-0.2.86-npm-deps/package-lock.json
claude-code-x86_64-darwin> Setting npm_config_cache to /nix/store/wz1153rixmjcd2b0vhrdp7vvzj6ma823-claude-code-0.2.86-npm-deps
claude-code-x86_64-darwin> Installing dependencies
claude-code-x86_64-darwin>
claude-code-x86_64-darwin> added 38 packages, and audited 39 packages in 733ms
claude-code-x86_64-darwin>
claude-code-x86_64-darwin> 9 packages are looking for funding
claude-code-x86_64-darwin>   run `npm fund` for details
claude-code-x86_64-darwin>
claude-code-x86_64-darwin> found 0 vulnerabilities
claude-code-x86_64-darwin> patching script interpreter paths in node_modules
claude-code-x86_64-darwin> node_modules/prebuild-install/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/bin/node"
claude-code-x86_64-darwin> node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/bin/node"
claude-code-x86_64-darwin> node_modules/better-sqlite3/deps/download.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/38rycfnr06w9iv5mq5cyjcwk6vi8bl8d-bash-5.2p37/bin/bash"
claude-code-x86_64-darwin> node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/bin/node"
claude-code-x86_64-darwin> npm error code 1
claude-code-x86_64-darwin> npm error path /private/tmp/nix-build-claude-code-0.2.86.drv-0/source/node_modules/better-sqlite3
claude-code-x86_64-darwin> npm error command failed
claude-code-x86_64-darwin> npm error command sh -c prebuild-install || node-gyp rebuild --release
claude-code-x86_64-darwin> npm error make: Entering directory '/private/tmp/nix-build-claude-code-0.2.86.drv-0/source/node_modules/better-sqlite3/build'
claude-code-x86_64-darwin> npm error   TOUCH ba23eeee118cd63e16015df367567cb043fed872.intermediate
claude-code-x86_64-darwin> npm error   ACTION deps_sqlite3_gyp_locate_sqlite3_target_copy_builtin_sqlite3 ba23eeee118cd63e16015df367567cb043fed872.intermediate
claude-code-x86_64-darwin> npm error   TOUCH Release/obj.target/deps/locate_sqlite3.stamp
claude-code-x86_64-darwin> npm error   CC(target) Release/obj.target/sqlite3/gen/sqlite3/sqlite3.o
claude-code-x86_64-darwin> npm error   LIBTOOL-STATIC Release/sqlite3.a
claude-code-x86_64-darwin> npm error rm ba23eeee118cd63e16015df367567cb043fed872.intermediate
claude-code-x86_64-darwin> npm error make: Leaving directory '/private/tmp/nix-build-claude-code-0.2.86.drv-0/source/node_modules/better-sqlite3/build'
claude-code-x86_64-darwin> npm error prebuild-install warn install EACCES: permission denied, access '/nix/store/wz1153rixmjcd2b0vhrdp7vvzj6ma823-claude-code-0.2.86-npm-deps'
claude-code-x86_64-darwin> npm error gyp info it worked if it ends with ok
claude-code-x86_64-darwin> npm error gyp info using node-gyp@11.0.0
claude-code-x86_64-darwin> npm error gyp info using node@22.14.0 | darwin | x64
claude-code-x86_64-darwin> npm error gyp info find Python using Python version 3.12.9 found at "/nix/store/xfpcpjzf3n22qqg2cd05i29x9mkk9ax3-python3-3.12.9/bin/python3"
claude-code-x86_64-darwin> npm error gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/0j3klfyqzwwr99ncgzz1ph7gf9kq7rbg-nodejs-22.14.0-source/include/node/config.gypi'
claude-code-x86_64-darwin> npm error gyp info spawn /nix/store/xfpcpjzf3n22qqg2cd05i29x9mkk9ax3-python3-3.12.9/bin/python3
claude-code-x86_64-darwin> npm error gyp info spawn args [
claude-code-x86_64-darwin> npm error gyp info spawn args '/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
claude-code-x86_64-darwin> npm error gyp info spawn args 'binding.gyp',
claude-code-x86_64-darwin> npm error gyp info spawn args '-f',
claude-code-x86_64-darwin> npm error gyp info spawn args 'make',
claude-code-x86_64-darwin> npm error gyp info spawn args '-I',
claude-code-x86_64-darwin> npm error gyp info spawn args '/private/tmp/nix-build-claude-code-0.2.86.drv-0/source/node_modules/better-sqlite3/build/config.gypi',
claude-code-x86_64-darwin> npm error gyp info spawn args '-I',
claude-code-x86_64-darwin> npm error gyp info spawn args '/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
claude-code-x86_64-darwin> npm error gyp info spawn args '-I',
claude-code-x86_64-darwin> npm error gyp info spawn args '/nix/store/0j3klfyqzwwr99ncgzz1ph7gf9kq7rbg-nodejs-22.14.0-source/common.gypi',
claude-code-x86_64-darwin> npm error gyp info spawn args '-Dlibrary=shared_library',
claude-code-x86_64-darwin> npm error gyp info spawn args '-Dvisibility=default',
claude-code-x86_64-darwin> npm error gyp info spawn args '-Dnode_root_dir=/nix/store/0j3klfyqzwwr99ncgzz1ph7gf9kq7rbg-nodejs-22.14.0-source',
claude-code-x86_64-darwin> npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp',
claude-code-x86_64-darwin> npm error gyp info spawn args '-Dnode_lib_file=/nix/store/0j3klfyqzwwr99ncgzz1ph7gf9kq7rbg-nodejs-22.14.0-source/$(Configuration)/node.lib',
claude-code-x86_64-darwin> npm error gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-claude-code-0.2.86.drv-0/source/node_modules/better-sqlite3',
claude-code-x86_64-darwin> npm error gyp info spawn args '-Dnode_engine=v8',
claude-code-x86_64-darwin> npm error gyp info spawn args '--depth=.',
claude-code-x86_64-darwin> npm error gyp info spawn args '--no-parallel',
claude-code-x86_64-darwin> npm error gyp info spawn args '--generator-output',
claude-code-x86_64-darwin> npm error gyp info spawn args 'build',
claude-code-x86_64-darwin> npm error gyp info spawn args '-Goutput_dir=.'
claude-code-x86_64-darwin> npm error gyp info spawn args ]
claude-code-x86_64-darwin> npm error gyp info spawn make
claude-code-x86_64-darwin> npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
claude-code-x86_64-darwin> npm error sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
claude-code-x86_64-darwin> npm error make: *** [deps/sqlite3.target.mk:244: Release/sqlite3.a] Error 126
claude-code-x86_64-darwin> npm error gyp ERR! build error
claude-code-x86_64-darwin> npm error gyp ERR! stack Error: `make` failed with exit code: 2
claude-code-x86_64-darwin> npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
claude-code-x86_64-darwin> npm error gyp ERR! System Darwin 24.4.0
claude-code-x86_64-darwin> npm error gyp ERR! command "/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/bin/node" "/nix/store/v0hpyc6r6qdwvydvgybn51jvajxqxz9f-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild" "--release"
claude-code-x86_64-darwin> npm error gyp ERR! cwd /private/tmp/nix-build-claude-code-0.2.86.drv-0/source/node_modules/better-sqlite3
claude-code-x86_64-darwin> npm error gyp ERR! node -v v22.14.0
claude-code-x86_64-darwin> npm error gyp ERR! node-gyp -v v11.0.0
claude-code-x86_64-darwin> npm error gyp ERR! not ok
claude-code-x86_64-darwin> npm error Log files were not written due to an error writing to the directory: /nix/store/wz1153rixmjcd2b0vhrdp7vvzj6ma823-claude-code-0.2.86-npm-deps/_logs
claude-code-x86_64-darwin> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
