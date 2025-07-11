From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semantic-release: 24.2.5 -> 24.2.7
Date: Fri, 11 Jul 2025 18:22:53 +0000
Message-ID: <421091.c3063297029@nixpkgs.nixlore.dev>
In-Reply-To: <421091@nixpkgs.nixlore.dev>
References: <421091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421091#issuecomment-3063297029
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421091`
Commit: `4e3861985f73afd0c2828b649c946e2bb7b87651`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- semantic-release

---
### `aarch64-linux`

  :x: 1 package failed to build:

- semantic-release

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- semantic-release

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- semantic-release

---

Error logs: `aarch64-linux`

semantic-release
<pre>npm error     import gyp  # noqa: E402
npm error     ^^^^^^^^^^
npm error   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 9, in <module>
npm error     import gyp.input
npm error   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/input.py", line 19, in <module>
npm error     from distutils.version import StrictVersion
npm error ModuleNotFoundError: No module named 'distutils'
npm error gyp ERR! configure error
npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
npm error gyp ERR! stack     at ChildProcess.onCpExit (/build/source/node_modules/node-gyp/lib/configure.js:325:16)
npm error gyp ERR! stack     at ChildProcess.emit (node:events:518:28)
npm error gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:293:12)
npm error gyp ERR! System Linux 6.12.36
npm error gyp ERR! command "/nix/store/jssj55ihylzsnzc83cybad4fgfs3bcny-nodejs-22.16.0/bin/node" "/build/source/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /build/source/node_modules/bufferutil
npm error gyp ERR! node -v v22.16.0
npm error gyp ERR! node-gyp -v v9.4.1
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/ca0yq3ybvnndjai9av0qfm044qi17sk1-semantic-release-24.2.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---

Error logs: `x86_64-darwin`

semantic-release
<pre>npm error gyp info spawn args '--no-parallel',
npm error gyp info spawn args '--generator-output',
npm error gyp info spawn args 'build',
npm error gyp info spawn args '-Goutput_dir=.'
npm error gyp info spawn args ]
npm error gyp info spawn make
npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
npm error sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
npm error make: *** [deps/cpu_features/cpu_features.target.mk:179: Release/cpu_features.a] Error 126
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/swzij8xmzv1c81rvhcf2fzlnarjpjcnb-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Darwin 24.5.0
npm error gyp ERR! command "/nix/store/swzij8xmzv1c81rvhcf2fzlnarjpjcnb-nodejs-22.16.0/bin/node" "/nix/store/swzij8xmzv1c81rvhcf2fzlnarjpjcnb-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /private/tmp/nix-build-semantic-release-24.2.6.drv-1/source/node_modules/cpu-features
npm error gyp ERR! node -v v22.16.0
npm error gyp ERR! node-gyp -v v11.0.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/ca0yq3ybvnndjai9av0qfm044qi17sk1-semantic-release-24.2.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---

Error logs: `aarch64-darwin`

semantic-release
<pre>npm error gyp info spawn args '--no-parallel',
npm error gyp info spawn args '--generator-output',
npm error gyp info spawn args 'build',
npm error gyp info spawn args '-Goutput_dir=.'
npm error gyp info spawn args ]
npm error gyp info spawn make
npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
npm error sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
npm error make: *** [deps/cpu_features/cpu_features.target.mk:182: Release/cpu_features.a] Error 126
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Darwin 24.5.0
npm error gyp ERR! command "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node" "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /private/tmp/nix-build-semantic-release-24.2.6.drv-0/source/node_modules/cpu-features
npm error gyp ERR! node -v v22.16.0
npm error gyp ERR! node-gyp -v v11.0.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/ca0yq3ybvnndjai9av0qfm044qi17sk1-semantic-release-24.2.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
