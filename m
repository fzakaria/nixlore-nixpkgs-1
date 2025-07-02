From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: 5.11.2 -> 5.12.1
Date: Wed, 02 Jul 2025 14:57:04 +0000
Message-ID: <421709.r2979516104@nixpkgs.nixlore.dev>
In-Reply-To: <421709@nixpkgs.nixlore.dev>
References: <421709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421709#pullrequestreview-2979516104
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution. It failed to be built on aarch64-darwin because it may need `darwin.apple_sdk` module.
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/58awadfmkrz0ars06anb676axa2vqy3h-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source/package-lock.json and /nix/store/njyj13nqd2j4ijcags557w77j0ahbp9f-mattermost-desktop-5.12.1-npm-deps/package-lock.json
Fixing lockfile
Making cache writable
Setting npm_config_cache to /private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/cache
Installing dependencies
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @types/jszip@3.4.1: This is a stub types definition. jszip provides its own type definitions, so you do not need this installed.

added 1419 packages, and audited 1421 packages in 12s

229 packages are looking for funding
  run `npm fund` for details

found [32m[1m0[22m[39m vulnerabilities
patching script interpreter paths in node_modules
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/dmg-license/bin/dmg-license.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/jest-junit/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/jest-junit/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/tsconfig-paths/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/import-local/fixtures/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/rimraf/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/7zip-bin/7x.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash"
node_modules/7zip-bin/linux/x64/do-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash"
node_modules/7zip-bin/linux/x64/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash"
node_modules/@ts-morph/common/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/eslint-plugin-import/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/jest-cli/bin/jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/babel-plugin-istanbul/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/mmjstool/bin/mmjstool: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/mmjstool/node_modules/webpack-cli/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/crc-32/bin/crc32.njs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/flat-cache/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/damerau-levenshtein/scripts/update-changelog.sh: interpreter directive changed from "#! /usr/bin/env bash" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/webpack-cli/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/ts-prune/lib/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/patch-package/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/patch-package/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/webpack/bin/webpack.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/macos-notification-state/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/regjsparser/bin/parser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/regjsparser/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/electron-connect/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/envinfo/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@babel/preset-env/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@babel/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@babel/helper-compilation-targets/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@babel/helper-create-regexp-features-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@babel/helper-create-class-features-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/pidtree/bin/pidtree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/exit/test/fixtures/create-files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash"
node_modules/cross-env/src/bin/cross-env-shell.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/cross-env/src/bin/cross-env.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/eslint-import-resolver-webpack/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/eslint-import-resolver-webpack/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/babel-plugin-polyfill-corejs2/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/config-file-ts/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@istanbuljs/load-nyc-config/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/eslint-plugin-react/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/eslint-plugin-react/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/npm-run-all/bin/run-p/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/npm-run-all/bin/run-s/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/npm-run-all/bin/npm-run-all/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/npm-run-all/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/npm-run-all/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/html-minifier-terser/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/create-jest/bin/create-jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/tar/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/sort-json/app/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/sh"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@electron/get/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/@electron/fuses/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/jest/bin/jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node"
[1mnpm[22m [31merror[39m [94mcode[39m [33m1[39m
[1mnpm[22m [31merror[39m [94mpath[39m /private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source
[1mnpm[22m [31merror[39m command failed
[1mnpm[22m [31merror[39m [94mcommand[39m sh -c patch-package && electron-builder install-app-deps
[1mnpm[22m [31merror[39m patch-package 8.0.0
[1mnpm[22m [31merror[39m Applying patches...
[1mnpm[22m [31merror[39m app-builder-lib@24.13.3 ✔
[1mnpm[22m [31merror[39m electron-context-menu@4.0.4 ✔
[1mnpm[22m [31merror[39m macos-notification-state@3.0.0 ✔
[1mnpm[22m [31merror[39m   • electron-builder  version=24.13.3
[1mnpm[22m [31merror[39m   • loaded configuration  file=/private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source/electron-builder.json
[1mnpm[22m [31merror[39m   • rebuilding native dependencies  dependencies=macos-notification-state@3.0.0, windows-focus-assist@1.4.0 platform=darwin arch=arm64
[1mnpm[22m [31merror[39m   ⨯ cannot execute  cause=exit status 1
[1mnpm[22m [31merror[39m                     errorOut=npm error code 1
[1mnpm[22m [31merror[39m     npm error path /private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source/node_modules/macos-notification-state
[1mnpm[22m [31merror[39m     npm error command failed
[1mnpm[22m [31merror[39m     npm error command sh -c node-gyp rebuild
[1mnpm[22m [31merror[39m     npm error make: Entering directory '/private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source/node_modules/macos-notification-state/build'
[1mnpm[22m [31merror[39m     npm error   CXX(target) Release/obj.target/focuscenter/lib/focus-center.o
[1mnpm[22m [31merror[39m     npm error make: Leaving directory '/private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source/node_modules/macos-notification-state/build'
[1mnpm[22m [31merror[39m     npm error gyp info it worked if it ends with ok
[1mnpm[22m [31merror[39m     npm error gyp info using node-gyp@11.0.0
[1mnpm[22m [31merror[39m     npm error gyp info using node@22.16.0 | darwin | arm64
[1mnpm[22m [31merror[39m     npm error gyp info find Python using Python version 3.13.4 found at "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3"
[1mnpm[22m [31merror[39m     npm error gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/q916q90nma27qyqidsl949xf43r2jgkg-nodejs-22.16.0-source/include/node/config.gypi'
[1mnpm[22m [31merror[39m     npm error gyp info spawn /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3
[1mnpm[22m [31merror[39m     npm error gyp info spawn args [
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args 'binding.gyp',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-f',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args 'make',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-I',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '/private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source/node_modules/macos-notification-state/build/config.gypi',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-I',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-I',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '/nix/store/q916q90nma27qyqidsl949xf43r2jgkg-nodejs-22.16.0-source/common.gypi',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-Dlibrary=shared_library',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-Dvisibility=default',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-Dnode_root_dir=/nix/store/q916q90nma27qyqidsl949xf43r2jgkg-nodejs-22.16.0-source',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-Dnode_lib_file=/nix/store/q916q90nma27qyqidsl949xf43r2jgkg-nodejs-22.16.0-source/$(Configuration)/node.lib',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source/node_modules/macos-notification-state',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-Dnode_engine=v8',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '--depth=.',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '--no-parallel',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '--generator-output',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args 'build',
[1mnpm[22m [31merror[39m     npm error gyp info spawn args '-Goutput_dir=.'
[1mnpm[22m [31merror[39m     npm error gyp info spawn args ]
[1mnpm[22m [31merror[39m     npm error gyp info spawn make
[1mnpm[22m [31merror[39m     npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
[1mnpm[22m [31merror[39m     npm error ../lib/focus-center.mm:27:5: error: use of undeclared identifier 'INFocusStatusCenter'
[1mnpm[22m [31merror[39m     npm error    27 |   [[INFocusStatusCenter defaultCenter]
[1mnpm[22m [31merror[39m     npm error       |     ^
[1mnpm[22m [31merror[39m     npm error 1 error generated.
[1mnpm[22m [31merror[39m     npm error make: *** [focuscenter.target.mk:132: Release/obj.target/focuscenter/lib/focus-center.o] Error 1
[1mnpm[22m [31merror[39m     npm error gyp ERR! build error 
[1mnpm[22m [31merror[39m     npm error gyp ERR! stack Error: `make` failed with exit code: 2
[1mnpm[22m [31merror[39m     npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
[1mnpm[22m [31merror[39m     npm error gyp ERR! System Darwin 24.4.0
[1mnpm[22m [31merror[39m     npm error gyp ERR! command "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node" "/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
[1mnpm[22m [31merror[39m     npm error gyp ERR! cwd /private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/source/node_modules/macos-notification-state
[1mnpm[22m [31merror[39m     npm error gyp ERR! node -v v22.16.0
[1mnpm[22m [31merror[39m     npm error gyp ERR! node-gyp -v v11.0.0
[1mnpm[22m [31merror[39m     npm error gyp ERR! not ok
[1mnpm[22m [31merror[39m     npm error A complete log of this run can be found in: /private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/cache/_logs/2025-07-02T14_53_24_525Z-debug-0.log
[1mnpm[22m [31merror[39m     
[1mnpm[22m [31merror[39m                     command=/nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/bin/node /nix/store/abxz7wpw5kwaijzzmf8rl4ga981vk8pc-nodejs-22.16.0/lib/node_modules/npm/bin/npm-cli.js rebuild macos-notification-state@3.0.0 windows-focus-assist@1.4.0
[1mnpm[22m [31merror[39m                     workingDir=
[1mnpm[22m [31merror[39m A complete log of this run can be found in: /private/tmp/nix-build-mattermost-desktop-5.12.1.drv-0/cache/_logs/2025-07-02T14_53_21_409Z-debug-0.log
```
