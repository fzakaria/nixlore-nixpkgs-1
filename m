From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Wed, 19 Mar 2025 14:15:15 +0000
Message-ID: <389107.c2736805221@nixpkgs.nixlore.dev>
In-Reply-To: <389107@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#issuecomment-2736805221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 389107`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- readest

  :white_check_mark: 19 packages built:

- alcom
- alexandria
- aonsoku
- cinny-desktop
- en-croissant
- fedistar
- gale
- gg-jj
- insulator2
- mouse-actions-gui
- pot
- quantframe
- restic-browser
- rquickshare
- rquickshare-legacy
- slimevr
- surrealist
- treedome
- wealthfolio

readest:
```
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/gqjd7vyqdikhh6xsf72whf53zk0zv41l-source
source root is source/apps/readest-app
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
tauriDisableUpdaterHook
Finished tauriDisableUpdaterHook
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/apps/readest-app/../../Cargo.lock and /build/readest-0.9.19-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Executing pnpmConfigHook
/build/source /build/source/apps/readest-app
Configuring pnpm store
/build /build/source /build/source/apps/readest-app
/build/source /build/source/apps/readest-app
Installing dependencies
Scope: all 3 workspace projects
Lockfile is up to date, resolution step is skipped
Progress: resolved [96m1[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
[1APackages: [32m+965[39m[0K

Progress: resolved [96m1[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m965[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m965[39m, reused [96m671[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m965[39m, reused [96m956[39m, downloaded [96m0[39m, added [96m955[39m
[1AProgress: resolved [96m965[39m, reused [96m959[39m, downloaded [96m0[39m, added [96m962[39m
[1AProgress: resolved [96m965[39m, reused [96m960[39m, downloaded [96m0[39m, added [96m963[39m
[1AProgress: resolved [96m965[39m, reused [96m961[39m, downloaded [96m0[39m, added [96m963[39m
[1AProgress: resolved [96m965[39m, reused [96m961[39m, downloaded [96m0[39m, added [96m965[39m, done

[96mdevDependencies:[39m
[32m+[39m @sindresorhus/tsconfig [90m6.0.0[39m
[32m+[39m eslint [90m9.16.0[39m
[32m+[39m eslint-config-prettier [90m9.1.0[39m
[32m+[39m husky [90m9.1.7[39m
[32m+[39m prettier [90m3.4.1[39m
[32m+[39m prettier-plugin-tailwindcss [90m0.6.9[39m
[32m+[39m typescript [90m5.7.2[39m

Done in 2.8s using pnpm v9.15.9
Patching scripts
patching script interpreter paths in node_modules/@eslint node_modules/@eslint-community node_modules/@next node_modules/@rushstack node_modules/@sindresorhus node_modules/@types node_modules/@typescript-eslint node_modules/eslint node_modules/eslint-config-next node_modules/eslint-config-prettier node_modules/eslint-import-resolver-node node_modules/eslint-import-resolver-typescript node_modules/eslint-module-utils node_modules/eslint-plugin-import node_modules/eslint-plugin-jsx-a11y node_modules/eslint-plugin-react node_modules/eslint-plugin-react-hooks node_modules/eslint-scope node_modules/eslint-visitor-keys node_modules/husky node_modules/prettier node_modules/prettier-plugin-tailwindcss node_modules/typescript node_modules/.bin node_modules/.modules.yaml node_modules/.pnpm
node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.bin/husky: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.bin/eslint-config-prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/damerau-levenshtein@1.0.8/node_modules/damerau-levenshtein/scripts/update-changelog.sh: interpreter directive changed from "#! /usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/.pnpm/postcss@8.4.49/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/parser/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/parser/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/espree@10.3.0/node_modules/espree/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn-private-class-elements@0.2.7_acorn@8.14.0/node_modules/acorn-private-class-elements/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/jsesc@3.0.2/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/bin/sucrase: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/bin/sucrase-node: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/i18next-scanner@4.6.0_typescript@5.7.2/node_modules/i18next-scanner/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/i18next-scanner@4.6.0_typescript@5.7.2/node_modules/i18next-scanner/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/i18next-scanner@4.6.0_typescript@5.7.2/node_modules/i18next-scanner/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/i18next-scanner@4.6.0_typescript@5.7.2/node_modules/i18next-scanner/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/sharp@0.33.5/node_modules/sharp/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.31.0_@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1.21.6__types_ijallin32th6e4btixr33jmxy4/node_modules/eslint-plugin-import/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.31.0_@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1.21.6__types_ijallin32th6e4btixr33jmxy4/node_modules/eslint-plugin-import/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-config-prettier@9.1.0_eslint@9.16.0_jiti@1.21.6_/node_modules/eslint-config-prettier/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-config-prettier@9.1.0_eslint@9.16.0_jiti@1.21.6_/node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/prebuild-install@7.1.2/node_modules/prebuild-install/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/prebuild-install@7.1.2/node_modules/prebuild-install/node_modules/.bin/rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/scheduler@0.23.2/node_modules/scheduler/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/prettier-plugin-tailwindcss@0.6.9_prettier@3.4.1/node_modules/prettier-plugin-tailwindcss/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+traverse@7.26.7/node_modules/@babel/traverse/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/glob@10.4.5/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/eslint-plugin-react-hooks@5.0.0_eslint@9.16.0_jiti@1.21.6_/node_modules/eslint-plugin-react-hooks/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/webpack@5.97.1/node_modules/webpack/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/webpack@5.97.1/node_modules/webpack/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/webpack@5.97.1/node_modules/webpack/bin/webpack.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@babel+parser@7.26.7/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/dist/bin-script.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/dist/bin-transpile.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/dist/bin-script-deprecated.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/dist/bin-esm.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/dist/bin-cwd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2/node_modules/ts-node/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/rollup@2.79.2/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/i18next@24.2.0_typescript@5.7.2/node_modules/i18next/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/i18next@24.2.0_typescript@5.7.2/node_modules/i18next/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node-addon-api@7.1.1/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/mkdirp@3.0.1/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/workbox-webpack-plugin@7.1.0_webpack@5.97.1/node_modules/workbox-webpack-plugin/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/autoprefixer@10.4.20_postcss@8.4.49/node_modules/autoprefixer/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/autoprefixer@10.4.20_postcss@8.4.49/node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/ts-api-utils@1.4.3_typescript@5.7.2/node_modules/ts-api-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-api-utils@1.4.3_typescript@5.7.2/node_modules/ts-api-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/cpx2@8.0.0/node_modules/cpx2/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/cpx2@8.0.0/node_modules/cpx2/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/cpx2@8.0.0/node_modules/cpx2/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/browserslist@4.24.4/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/browserslist@4.24.4/node_modules/browserslist/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@ducanh2912+next-pwa@10.2.9_next@15.1.6_@babel+core@7.26.7_react-dom@19.0.0_react@19.0.0__react@19.0.0__webpack@5.97.1/node_modules/@ducanh2912/next-pwa/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@ducanh2912+next-pwa@10.2.9_next@15.1.6_@babel+core@7.26.7_react-dom@19.0.0_react@19.0.0__react@19.0.0__webpack@5.97.1/node_modules/@ducanh2912/next-pwa/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@ducanh2912+next-pwa@10.2.9_next@15.1.6_@babel+core@7.26.7_react-dom@19.0.0_react@19.0.0__react@19.0.0__webpack@5.97.1/node_modules/@ducanh2912/next-pwa/node_modules/.bin/next: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-import-resolver-node@0.3.9/node_modules/eslint-import-resolver-node/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node-abi@3.71.0/node_modules/node-abi/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-import-resolver-typescript@3.6.3_@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1_4lomaaz4dxioktvlam3hrl6cxq/node_modules/eslint-import-resolver-typescript/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/resolve@2.0.0-next.5/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@rollup+plugin-babel@5.3.1_@babel+core@7.26.7_rollup@2.79.2/node_modules/@rollup/plugin-babel/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/nanoid@3.3.8/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@surma+rollup-plugin-off-main-thread@2.2.3/node_modules/@surma/rollup-plugin-off-main-thread/node_modules/.bin/ejs: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@surma+rollup-plugin-off-main-thread@2.2.3/node_modules/@surma/rollup-plugin-off-main-thread/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/prop-types@15.8.1/node_modules/prop-types/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/type-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/glob@11.0.0/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/postcss-selector-parser@6.1.2/node_modules/postcss-selector-parser/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-import@15.1.0_postcss@8.4.49/node_modules/postcss-import/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/is-bun-module@1.3.0/node_modules/is-bun-module/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/json5@1.0.2/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/rollup@4.28.0/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/workbox-build@7.1.1/node_modules/workbox-build/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/cross-spawn@7.0.6/node_modules/cross-spawn/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/loose-envify@1.4.0/node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@babel+helper-define-polyfill-provider@0.6.3_@babel+core@7.26.7/node_modules/@babel/helper-define-polyfill-provider/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.16.0_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/@typescript-eslint/utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/yaml@2.6.1/node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/node-env-run@4.0.2/node_modules/node-env-run/dist/bin/node-env-run.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/uuid@9.0.1/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/eslint-config-next@15.0.3_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/eslint-config-next/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-config-next@15.0.3_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/eslint-config-next/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-config-next@15.0.3_eslint@9.16.0_jiti@1.21.6__typescript@5.7.2/node_modules/eslint-config-next/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@eslint-community+eslint-utils@4.4.1_eslint@9.16.0_jiti@1.21.6_/node_modules/@eslint-community/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/fast-xml-parser@4.4.1/node_modules/fast-xml-parser/src/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/update-browserslist-db@1.1.1_browserslist@4.24.2/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/update-browserslist-db@1.1.1_browserslist@4.24.2/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn-jsx@5.3.2_acorn@8.14.0/node_modules/acorn-jsx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/cssesc@3.0.0/node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@babel+preset-env@7.26.7_@babel+core@7.26.7/node_modules/@babel/preset-env/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.4.49_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/postcss-load-config/node_modules/.bin/ts-node-script: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.4.49_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/postcss-load-config/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.4.49_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/postcss-load-config/node_modules/.bin/ts-node-cwd: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.4.49_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/postcss-load-config/node_modules/.bin/ts-node-esm: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.4.49_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/postcss-load-config/node_modules/.bin/ts-node-transpile-only: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.4.49_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/postcss-load-config/node_modules/.bin/ts-script: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.4.49_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/postcss-load-config/node_modules/.bin/ts-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/regjsparser@0.12.0/node_modules/regjsparser/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/regjsparser@0.12.0/node_modules/regjsparser/bin/parser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/loader-utils@2.0.4/node_modules/loader-utils/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/json5@2.2.3/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@eslint+eslintrc@3.2.0/node_modules/@eslint/eslintrc/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+pluginutils@5.1.2_rollup@2.79.2/node_modules/@rollup/pluginutils/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-terser@0.4.4_rollup@4.28.0/node_modules/@rollup/plugin-terser/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-terser@0.4.4_rollup@4.28.0/node_modules/@rollup/plugin-terser/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+template@7.25.9/node_modules/@babel/template/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn-class-fields@0.3.7_acorn@8.14.0/node_modules/acorn-class-fields/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn@8.14.0/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/css-selector-tokenizer@0.8.0/node_modules/css-selector-tokenizer/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@smithy+middleware-retry@4.0.3/node_modules/@smithy/middleware-retry/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.26.5/node_modules/@babel/helper-compilation-targets/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.26.5/node_modules/@babel/helper-compilation-targets/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+helper-create-class-features-plugin@7.25.9_@babel+core@7.26.7/node_modules/@babel/helper-create-class-features-plugin/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/react@18.3.1/node_modules/react/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/resolve@1.22.8/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/next@15.1.6_@babel+core@7.26.7_react-dom@19.0.0_react@19.0.0__react@19.0.0/node_modules/next/dist/bin/next: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/rc@1.2.8/node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@babel+core@7.26.7/node_modules/@babel/core/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+core@7.26.7/node_modules/@babel/core/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+core@7.26.7/node_modules/@babel/core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/tailwind: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ejs: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node-cwd: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node-esm: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/dotenv: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/postcss: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/jake: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/regjsparser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/prebuild-install: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/cpx: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/sucrase-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node-script: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/i18next-scanner: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/cssbeautify: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/autoprefixer: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/tailwindcss: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node-transpile-only: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/nodenv: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-script: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-env-run: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/tauri: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/sucrase: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/fxparser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/next: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+helper-create-regexp-features-plugin@7.26.3_@babel+core@7.26.7/node_modules/@babel/helper-create-regexp-features-plugin/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+generator@7.26.5/node_modules/@babel/generator/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+generator@7.26.5/node_modules/@babel/generator/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-node-resolve@15.3.0_rollup@2.79.2/node_modules/@rollup/plugin-node-resolve/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-node-resolve@15.3.0_rollup@2.79.2/node_modules/@rollup/plugin-node-resolve/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/react-dom@18.3.1_react@18.3.1/node_modules/react-dom/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/semver@6.3.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/canvas@3.0.0-rc2/node_modules/canvas/node_modules/.bin/prebuild-install: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@smithy+middleware-retry@4.0.4/node_modules/@smithy/middleware-retry/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@5.1.0_jiti@1.21.6_postcss@8.4.49/node_modules/postcss-load-config/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss-load-config@5.1.0_jiti@1.21.6_postcss@8.4.49/node_modules/postcss-load-config/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/esprima-next@5.8.4/node_modules/esprima-next/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/esprima-next@5.8.4/node_modules/esprima-next/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@tauri-apps+cli@2.2.7/node_modules/@tauri-apps/cli/tauri.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/postcss-cli@11.0.0_jiti@1.21.6_postcss@8.4.49/node_modules/postcss-cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/browserslist@4.24.2/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/browserslist@4.24.2/node_modules/browserslist/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/prettier@3.4.1/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/eslint-plugin-react@7.37.2_eslint@9.16.0_jiti@1.21.6_/node_modules/eslint-plugin-react/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-react@7.37.2_eslint@9.16.0_jiti@1.21.6_/node_modules/eslint-plugin-react/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-react@7.37.2_eslint@9.16.0_jiti@1.21.6_/node_modules/eslint-plugin-react/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/dotenv-cli@7.4.4/node_modules/dotenv-cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/semver@7.6.3/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/tsconfig-paths@3.15.0/node_modules/tsconfig-paths/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint@9.16.0_jiti@1.21.6/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/eslint@9.16.0_jiti@1.21.6/node_modules/eslint/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/jake@10.9.2/node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/jake@10.9.2/node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/.pnpm/regexpu-core@6.2.0/node_modules/regexpu-core/node_modules/.bin/regjsparser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss@8.4.31/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.16.0_@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1_wqlm2tpnk5ri6fhsn7klmlm5va/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.16.0_@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1_wqlm2tpnk5ri6fhsn7klmlm5va/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.16.0_@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1_wqlm2tpnk5ri6fhsn7klmlm5va/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/jsesc@3.1.0/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/acorn-static-class-features@0.2.4_acorn@8.14.0/node_modules/acorn-static-class-features/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+pluginutils@3.1.0_rollup@2.79.2/node_modules/@rollup/pluginutils/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/cssbeautify@0.3.1/node_modules/cssbeautify/bin/cssbeautify: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/husky@9.1.7/node_modules/husky/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/tailwindcss@3.4.17_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/tailwindcss/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.17_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/tailwindcss/node_modules/.bin/sucrase: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.17_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/tailwindcss/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.17_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/tailwindcss/node_modules/.bin/sucrase-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.17_ts-node@10.9.2_@types+node@22.10.1_typescript@5.7.2_/node_modules/tailwindcss/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/postcss-selector-parser@7.0.0/node_modules/postcss-selector-parser/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/terser@5.36.0/node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/terser@5.36.0/node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/terser@5.36.0/node_modules/terser/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/terser-webpack-plugin@5.3.10_webpack@5.97.1/node_modules/terser-webpack-plugin/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/terser-webpack-plugin@5.3.10_webpack@5.97.1/node_modules/terser-webpack-plugin/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn-private-methods@0.3.3_acorn@8.14.0/node_modules/acorn-private-methods/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-node-resolve@15.3.0_rollup@4.28.0/node_modules/@rollup/plugin-node-resolve/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-node-resolve@15.3.0_rollup@4.28.0/node_modules/@rollup/plugin-node-resolve/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-jsx-a11y@6.10.2_eslint@9.16.0_jiti@1.21.6_/node_modules/eslint-plugin-jsx-a11y/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/update-browserslist-db@1.1.1_browserslist@4.24.4/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/update-browserslist-db@1.1.1_browserslist@4.24.4/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-module-utils@2.12.0_@typescript-eslint+parser@8.16.0_eslint@9.16.0_jiti@1.21.6__typesc_gqfd4dtergn7ivbwpynvdlnmuy/node_modules/eslint-module-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-replace@2.4.2_rollup@2.79.2/node_modules/@rollup/plugin-replace/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn-walk@8.3.4/node_modules/acorn-walk/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/core-js-compat@3.40.0/node_modules/core-js-compat/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript@5.7.2/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/typescript@5.7.2/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/acorn-stage3@4.0.0_acorn@8.14.0/node_modules/acorn-stage3/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@aws-sdk+core@3.734.0/node_modules/@aws-sdk/core/node_modules/.bin/fxparser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/workbox-build@7.1.0/node_modules/workbox-build/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-terser@0.4.4_rollup@2.79.2/node_modules/@rollup/plugin-terser/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+plugin-terser@0.4.4_rollup@2.79.2/node_modules/@rollup/plugin-terser/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+pluginutils@5.1.2_rollup@4.28.0/node_modules/@rollup/pluginutils/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/babel-plugin-polyfill-corejs2@0.4.12_@babel+core@7.26.7/node_modules/babel-plugin-polyfill-corejs2/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/ejs@3.1.10/node_modules/ejs/node_modules/.bin/jake: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/ejs@3.1.10/node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/raw-loader@4.0.2_webpack@5.97.1/node_modules/raw-loader/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/jiti@1.21.6/node_modules/jiti/bin/jiti.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.16.0_typescript@5.7.2/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.16.0_typescript@5.7.2/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.16.0_typescript@5.7.2/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
/build/source/apps/readest-app
Finished pnpmConfigHook
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing tauriBuildHook

> @readest/readest-app@0.9.19 setup-pdfjs /build/source/apps/readest-app
> pnpm prepare-public-vendor && pnpm copy-pdfjs


> @readest/readest-app@0.9.19 prepare-public-vendor /build/source/apps/readest-app
> mkdirp ./public/vendor/pdfjs


> @readest/readest-app@0.9.19 copy-pdfjs /build/source/apps/readest-app
> pnpm copy-pdfjs-js && pnpm copy-pdfjs-fonts && pnpm copy-flatten-pdfjs-css


> @readest/readest-app@0.9.19 copy-pdfjs-js /build/source/apps/readest-app
> cpx "../../packages/foliate-js/node_modules/pdfjs-dist/legacy/build/{pdf.worker.min.mjs,pdf.mjs,pdf.d.mts}" ./public/vendor/pdfjs


> @readest/readest-app@0.9.19 copy-pdfjs-fonts /build/source/apps/readest-app
> cpx "../../packages/foliate-js/node_modules/pdfjs-dist/{cmaps,standard_fonts}/*" ./public/vendor/pdfjs


> @readest/readest-app@0.9.19 copy-flatten-pdfjs-css /build/source/apps/readest-app
> pnpm copy-flatten-pdfjs-annotation-layer-css && pnpm copy-flatten-pdfjs-text-layer-css


> @readest/readest-app@0.9.19 copy-flatten-pdfjs-annotation-layer-css /build/source/apps/readest-app
> npx postcss "../../packages/foliate-js/vendor/pdfjs/annotation_layer_builder.css" --no-map -u postcss-nested > ./public/vendor/pdfjs/annotation_layer_builder.css


> @readest/readest-app@0.9.19 copy-flatten-pdfjs-text-layer-css /build/source/apps/readest-app
> npx postcss "../../packages/foliate-js/vendor/pdfjs/text_layer_builder.css" --no-map -u postcss-nested > ./public/vendor/pdfjs/text_layer_builder.css

/build/source/apps/readest-app/src-tauri /build/source/apps/readest-app
cargo-tauri.hook cargoFlags: -j 48 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
    [1m[32mRunning[0m beforeBuildCommand `pnpm build`

> @readest/readest-app@0.9.19 build /build/source/apps/readest-app
> dotenv -e .env.tauri -- next build

 [33m[1m⚠[22m[39m Specified "headers" will not automatically work with "output: export". See more info here: https://nextjs.org/docs/messages/export-no-custom-routes
[35m[1mAttention[22m[39m: Next.js now collects completely anonymous telemetry regarding usage.
This information is used to shape Next.js' roadmap and prioritize features.
You can learn more, including how to opt-out if you'd not like to participate in this anonymous program, by visiting the following URL:
[36mhttps://nextjs.org/telemetry[39m

 [33m[1m⚠[22m[39m Specified "headers" will not automatically work with "output: export". See more info here: https://nextjs.org/docs/messages/export-no-custom-routes
   [1m[38;2;173;127;168m▲ Next.js 15.1.6[39m[22m
   - Environments: .env

 [37m[1m [22m[39m Creating an optimized production build ...
 [37m[1m○[22m[39m (pwa) PWA support is disabled.

🌼   [35mdaisyUI[39m [2m4.12.23[22m
├─ [32m✔︎[39m 20 themes added[2m		https://daisyui.com/docs/themes[22m
╰─ [32m❤︎[39m [0mSupport daisyUI project:[0m	[2mhttps://opencollective.com/daisyui[22m

 [32m[1m✓[22m[39m Compiled successfully
 [32m[1m✓[22m[39m Linting and checking validity of types pes  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m..[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m...[39m[2K[1G [37m[1m [22m[39m Linting and checking validity of types  [36m.[39m[2K[1G[?25h [37m[1m [22m[39m Linting and checking validity of types    
 [32m[1m✓[22m[39m Collecting page data ata  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting page data  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting page data  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting page data  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting page data  [36m..[39m[2K[1G[?25h [37m[1m [22m[39m Collecting page data    
[?25l [37m[1m [22m[39m Generating static pages (0/12)  [36m[    ][39m[2K[1G [37m[1m [22m[39m Generating static pages (0/12)  [36m[=   ][39m[2K[1G [37m[1m [22m[39m Generating static pages (0/12)  [36m[==  ][39m[2K[1G[?25h [32m[1m✓[22m[39m Generating static pages (12/12)
 [32m[1m✓[22m[39m Collecting build traces mization  [36m.[39m[?25l [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m...[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m.[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m.[39m[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m..[39m[2K[1G [37m[1m [22m[39m Collecting build traces  [36m..[39m[2K[1G[?25h [37m[1m [22m[39m Collecting build traces    
[2K[1G [37m[1m [22m[39m Finalizing page optimization  [36m...[39m[2K[1G[?25h [33m[1m⚠[22m[39m rewrites, redirects, and headers are not applied when exporting your application, detected (headers). See more info here: https://nextjs.org/docs/messages/export-no-custom-routes
[2K[1G[?25h [33m[1m⚠[22m[39m [33mStatically exporting a Next.js application via `next export` disables API routes and middleware.[39m
[33mThis command is meant for static-only hosts, and is [1mnot necessary to make your application static.[22m[39m
[33mPages in your application without server-side data dependencies will be automatically statically exported by `next build`, including pages powered by `getStaticProps`.[39m
[33mLearn more: https://nextjs.org/docs/messages/api-routes-static-export[39m
[2K[1G [37m[1m [22m[39m Exporting (0/4)  [36m[=== ][39m[2K[1G[?25h[2K[1G[?25h [32m[1m✓[22m[39m Exporting (4/4)
 [32m[1m✓[22m[39m Finalizing page optimization 

[4mRoute (app)[24m                                [4mSize[24m     [4mFirst Load JS[24m
┌ ○ /                                      141 B           [37m[1m107 kB[22m[39m
├ ○ /_not-found                            990 B           [37m[1m108 kB[22m[39m
├ ○ /auth                                  25.2 kB         [37m[1m204 kB[22m[39m
├ ○ /auth/callback                         1.47 kB         [37m[1m142 kB[22m[39m
├ ○ /auth/error                            549 B           [37m[1m121 kB[22m[39m
├ ○ /library                               14.6 kB         [37m[1m226 kB[22m[39m
├ ○ /offline                               178 B           [37m[1m112 kB[22m[39m
├ ○ /reader                                58.5 kB         [37m[1m271 kB[22m[39m
└ ○ /user                                  6.67 kB         [37m[1m188 kB[22m[39m
+ First Load JS shared by all              [37m[1m107 kB[22m[39m
  ├ chunks/18ad7009-45fcb8b740970876.js    53 kB
  ├ chunks/4405-772d66af6f05150d.js        50.8 kB
  └ other shared chunks (total)            2.79 kB

[4mRoute (pages)[24m                              [4mSize[24m     [4mFirst Load JS[24m
┌   /_app                                  0 B             [37m[1m191 kB[22m[39m
├ ƒ /api/deepl/translate                   0 B             [37m[1m191 kB[22m[39m
├ ƒ /api/storage/delete                    0 B             [37m[1m191 kB[22m[39m
├ ƒ /api/storage/download                  0 B             [37m[1m191 kB[22m[39m
├ ƒ /api/storage/upload                    0 B             [37m[1m191 kB[22m[39m
├ ƒ /api/sync                              0 B             [37m[1m191 kB[22m[39m
├ ƒ /api/user/delete                       0 B             [37m[1m191 kB[22m[39m
└ ○ /reader/[ids] ([32m563 ms[39m)                 119 kB          [37m[1m311 kB[22m[39m
+ First Load JS shared by all              [37m[1m333 kB[22m[39m
  ├ chunks/framework-c993d8d3cb5141f4.js   57.5 kB
  ├ chunks/main-3587aba38e1c05dd.js        33.9 kB
  ├ chunks/pages/_app-63f85974016545a8.js  97.3 kB
  ├ css/d6c4c29551c7de5c.css               142 kB
  └ other shared chunks (total)            2.58 kB

○  (Static)   prerendered as static content
ƒ  (Dynamic)  server-rendered on demand

[?25h[1m[33mwarning[0m[1m:[0m patch for the non root package will be ignored, specify patch at the workspace root:
package:   /build/source/apps/readest-app/src-tauri/Cargo.toml
workspace: /build/source/Cargo.toml
[1m[32m   Compiling[0m proc-macro2 v1.0.93
[1m[32m   Compiling[0m unicode-ident v1.0.16
[1m[32m   Compiling[0m serde v1.0.217
[1m[32m   Compiling[0m equivalent v1.0.1
[1m[32m   Compiling[0m hashbrown v0.15.2
[1m[32m   Compiling[0m autocfg v1.4.0
[1m[32m   Compiling[0m smallvec v1.13.2
[1m[32m   Compiling[0m winnow v0.7.0
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m libc v0.2.169
[1m[32m   Compiling[0m syn v1.0.109
[1m[32m   Compiling[0m heck v0.5.0
[1m[32m   Compiling[0m byteorder v1.5.0
[1m[32m   Compiling[0m pkg-config v0.3.31
[1m[32m   Compiling[0m siphasher v0.3.11
[1m[32m   Compiling[0m thiserror v1.0.69
[1m[32m   Compiling[0m semver v1.0.25
[1m[32m   Compiling[0m getrandom v0.1.16
[1m[32m   Compiling[0m target-lexicon v0.12.16
[1m[32m   Compiling[0m pin-project-lite v0.2.16
[1m[32m   Compiling[0m siphasher v1.0.1
[1m[32m   Compiling[0m parking_lot_core v0.9.10
[1m[32m   Compiling[0m version-compare v0.2.0
[1m[32m   Compiling[0m stable_deref_trait v1.2.0
[1m[32m   Compiling[0m proc-macro-hack v0.5.20+deprecated
[1m[32m   Compiling[0m futures-core v0.3.31
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m fnv v1.0.7
[1m[32m   Compiling[0m typeid v1.0.2
[1m[32m   Compiling[0m thiserror v2.0.11
[1m[32m   Compiling[0m strsim v0.11.1
[1m[32m   Compiling[0m camino v1.1.9
[1m[32m   Compiling[0m writeable v0.5.5
[1m[32m   Compiling[0m once_cell v1.20.2
[1m[32m   Compiling[0m litemap v0.7.4
[1m[32m   Compiling[0m ident_case v1.0.1
[1m[32m   Compiling[0m anyhow v1.0.95
[1m[32m   Compiling[0m convert_case v0.4.0
[1m[32m   Compiling[0m icu_locid_transform_data v1.5.0
[1m[32m   Compiling[0m schemars v0.8.21
[1m[32m   Compiling[0m icu_properties_data v1.5.0
[1m[32m   Compiling[0m icu_normalizer_data v1.5.0
[1m[32m   Compiling[0m new_debug_unreachable v1.0.6
[1m[32m   Compiling[0m write16 v1.0.0
[1m[32m   Compiling[0m scopeguard v1.2.0
[1m[32m   Compiling[0m serde_json v1.0.138
[1m[32m   Compiling[0m utf8_iter v1.0.4
[1m[32m   Compiling[0m itoa v1.0.14
[1m[32m   Compiling[0m utf16_iter v1.0.5
[1m[32m   Compiling[0m mac v0.1.1
[1m[32m   Compiling[0m precomputed-hash v0.1.1
[1m[32m   Compiling[0m phf_shared v0.8.0
[1m[32m   Compiling[0m phf_shared v0.10.0
[1m[32m   Compiling[0m futures-io v0.3.31
[1m[32m   Compiling[0m phf_shared v0.11.3
[1m[32m   Compiling[0m ryu v1.0.19
[1m[32m   Compiling[0m dtoa v1.0.9
[1m[32m   Compiling[0m bitflags v1.3.2
[1m[32m   Compiling[0m log v0.4.25
[1m[32m   Compiling[0m winnow v0.5.40
[1m[32m   Compiling[0m utf-8 v0.7.6
[1m[32m   Compiling[0m futf v0.1.5
[1m[32m   Compiling[0m percent-encoding v2.3.1
[1m[32m   Compiling[0m matches v0.1.10
[1m[32m   Compiling[0m hashbrown v0.12.3
[1m[32m   Compiling[0m alloc-no-stdlib v2.0.4
[1m[32m   Compiling[0m unic-common v0.9.0
[1m[32m   Compiling[0m itoa v0.4.8
[1m[32m   Compiling[0m unic-char-range v0.9.0
[1m[32m   Compiling[0m nodrop v0.1.14
[1m[32m   Compiling[0m regex-syntax v0.8.5
[1m[32m   Compiling[0m fxhash v0.2.1
[1m[32m   Compiling[0m thin-slice v0.1.1
[1m[32m   Compiling[0m phf v0.10.1
[1m[32m   Compiling[0m form_urlencoded v1.2.1
[1m[32m   Compiling[0m tendril v0.4.3
[1m[32m   Compiling[0m dtoa-short v0.3.5
[1m[32m   Compiling[0m unic-ucd-version v0.9.0
[1m[32m   Compiling[0m alloc-stdlib v0.2.2
[1m[32m   Compiling[0m unic-char-property v0.9.0
[1m[32m   Compiling[0m servo_arc v0.1.1
[1m[32m   Compiling[0m same-file v1.0.6
[1m[32m   Compiling[0m dyn-clone v1.0.18
[1m[32m   Compiling[0m bytes v1.9.0
[1m[32m   Compiling[0m dunce v1.0.5
[1m[32m   Compiling[0m indexmap v1.9.3
[1m[32m   Compiling[0m lock_api v0.4.12
[1m[32m   Compiling[0m slab v0.4.9
[1m[32m   Compiling[0m glob v0.3.2
[1m[32m   Compiling[0m futures-sink v0.3.31
[1m[32m   Compiling[0m value-bag v1.10.0
[1m[32m   Compiling[0m pin-utils v0.1.0
[1m[32m   Compiling[0m futures-task v0.3.31
[1m[32m   Compiling[0m unic-ucd-ident v0.9.0
[1m[32m   Compiling[0m brotli-decompressor v4.0.2
[1m[32m   Compiling[0m walkdir v2.5.0
[1m[32m   Compiling[0m version_check v0.9.5
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m futures-channel v0.3.31
[1m[32m   Compiling[0m tracing-core v0.1.33
[1m[32m   Compiling[0m option-ext v0.2.0
[1m[32m   Compiling[0m crossbeam-utils v0.8.21
[1m[32m   Compiling[0m heck v0.4.1
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m indexmap v2.7.1
[1m[32m   Compiling[0m cc v1.2.11
[1m[32m   Compiling[0m gio v0.18.4
[1m[32m   Compiling[0m memoffset v0.9.1
[1m[32m   Compiling[0m proc-macro-error-attr v1.0.4
[1m[32m   Compiling[0m proc-macro-error v1.0.4
[1m[32m   Compiling[0m typenum v1.17.0
[1m[32m   Compiling[0m http v1.2.0
[1m[32m   Compiling[0m generic-array v0.14.7
[1m[32m   Compiling[0m gtk v0.18.2
[1m[32m   Compiling[0m mime v0.3.17
[1m[32m   Compiling[0m cfg-expr v0.15.8
[1m[32m   Compiling[0m x11 v2.21.0
[1m[32m   Compiling[0m time-core v0.1.2
[1m[32m   Compiling[0m simd-adler32 v0.3.7
[1m[32m   Compiling[0m quote v1.0.38
[1m[32m   Compiling[0m powerfmt v0.2.0
[1m[32m   Compiling[0m num-conv v0.1.0
[1m[32m   Compiling[0m cookie v0.18.1
[1m[32m   Compiling[0m num_threads v0.1.7
[1m[32m   Compiling[0m lazy_static v1.5.0
[1m[32m   Compiling[0m brotli v7.0.0
[1m[32m   Compiling[0m adler2 v2.0.0
[1m[32m   Compiling[0m x11-dl v2.21.0
[1m[32m   Compiling[0m time-macros v0.2.19
[1m[32m   Compiling[0m syn v2.0.98
[1m[32m   Compiling[0m deranged v0.3.11
[1m[32m   Compiling[0m crc32fast v1.4.2
[1m[32m   Compiling[0m raw-window-handle v0.6.2
[1m[32m   Compiling[0m fdeflate v0.3.7
[1m[32m   Compiling[0m miniz_oxide v0.8.3
[1m[32m   Compiling[0m cpufeatures v0.2.17
[1m[32m   Compiling[0m getrandom v0.2.15
[1m[32m   Compiling[0m dirs-sys v0.4.1
[1m[32m   Compiling[0m tauri-runtime v2.3.0
[1m[32m   Compiling[0m wry v0.48.1
[1m[32m   Compiling[0m tauri-runtime-wry v2.3.0
[1m[32m   Compiling[0m crossbeam-channel v0.5.14
[1m[32m   Compiling[0m unicode-segmentation v1.12.0
[1m[32m   Compiling[0m base64 v0.22.1
[1m[32m   Compiling[0m http-range v0.1.5
[1m[32m   Compiling[0m httparse v1.10.0
[1m[32m   Compiling[0m tower-service v0.3.3
[1m[32m   Compiling[0m rand_core v0.5.1
[1m[32m   Compiling[0m rand_core v0.6.4
[1m[32m   Compiling[0m dirs v5.0.1
[1m[32m   Compiling[0m try-lock v0.2.5
[1m[32m   Compiling[0m parking v2.2.1
[1m[32m   Compiling[0m parking_lot v0.12.3
[1m[32m   Compiling[0m rustix v0.38.44
[1m[32m   Compiling[0m concurrent-queue v2.5.0
[1m[32m   Compiling[0m want v0.3.1
[1m[32m   Compiling[0m rand_pcg v0.2.1
[1m[32m   Compiling[0m rustversion v1.0.19
[1m[32m   Compiling[0m tower-layer v0.3.3
[1m[32m   Compiling[0m linux-raw-sys v0.4.15
[1m[32m   Compiling[0m http v0.2.12
[1m[32m   Compiling[0m either v1.13.0
[1m[32m   Compiling[0m fastrand v2.3.0
[1m[32m   Compiling[0m atomic-waker v1.1.2
[1m[32m   Compiling[0m flate2 v1.0.35
[1m[32m   Compiling[0m event-listener v5.4.0
[1m[32m   Compiling[0m static_assertions v1.1.0
[1m[32m   Compiling[0m winnow v0.6.26
[1m[32m   Compiling[0m httpdate v1.0.3
[1m[32m   Compiling[0m crunchy v0.2.3
[1m[32m   Compiling[0m rustls-pki-types v1.11.0
[1m[32m   Compiling[0m spin v0.9.8
[1m[32m   Compiling[0m tiny-keccak v2.0.2
[1m[32m   Compiling[0m untrusted v0.9.0
[1m[32m   Compiling[0m http-body v1.0.1
[1m[32m   Compiling[0m matchit v0.7.3
[1m[32m   Compiling[0m async-task v4.7.1
[1m[32m   Compiling[0m itertools v0.12.1
[1m[32m   Compiling[0m futures-lite v2.6.0
[1m[32m   Compiling[0m sync_wrapper v0.1.2
[1m[32m   Compiling[0m rustls v0.23.22
[1m[32m   Compiling[0m cfg_aliases v0.2.1
[1m[32m   Compiling[0m base64 v0.21.7
[1m[32m   Compiling[0m endi v1.1.0
[1m[32m   Compiling[0m subtle v2.6.1
[1m[32m   Compiling[0m event-listener-strategy v0.5.3
[1m[32m   Compiling[0m zeroize v1.8.1
[1m[32m   Compiling[0m nix v0.29.0
[1m[32m   Compiling[0m png v0.17.16
[1m[32m   Compiling[0m regex-automata v0.4.9
[1m[32m   Compiling[0m piper v0.2.4
[1m[32m   Compiling[0m yeslogic-fontconfig-sys v6.0.0
[1m[32m   Compiling[0m num-traits v0.2.19
[1m[32m   Compiling[0m psl-types v2.0.11
[1m[32m   Compiling[0m litrs v0.4.1
[1m[32m   Compiling[0m regex-syntax v0.6.29
[1m[32m   Compiling[0m mio v1.0.3
[1m[32m   Compiling[0m socket2 v0.5.8
[1m[32m   Compiling[0m dirs-sys v0.5.0
[1m[32m   Compiling[0m ring v0.17.8
[1m[32m   Compiling[0m dirs v6.0.0
[1m[32m   Compiling[0m async-lock v3.4.0
[1m[32m   Compiling[0m async-channel v2.3.1
[1m[32m   Compiling[0m signal-hook-registry v1.4.2
[1m[32m   Compiling[0m utf8parse v0.2.2
[1m[32m   Compiling[0m webpki-roots v0.26.8
[1m[32m   Compiling[0m is-docker v0.2.0
[1m[32m   Compiling[0m http-body v0.4.6
[1m[32m   Compiling[0m anstyle-parse v0.2.6
[1m[32m   Compiling[0m sync_wrapper v1.0.2
[1m[32m   Compiling[0m libloading v0.8.6
[1m[32m   Compiling[0m const-random-macro v0.1.16
[1m[32m   Compiling[0m encoding_rs v0.8.35
[1m[32m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[32m   Compiling[0m document-features v0.2.10
[1m[32m   Compiling[0m colorchoice v1.0.3
[1m[32m   Compiling[0m anstyle v1.0.10
[1m[32m   Compiling[0m anstyle-query v1.1.2
[1m[32m   Compiling[0m overload v0.1.1
[1m[32m   Compiling[0m getrandom v0.3.1
[1m[32m   Compiling[0m blocking v1.6.1
[1m[32m   Compiling[0m http-range-header v0.3.1
[1m[32m   Compiling[0m rust_decimal v1.36.0
[1m[32m   Compiling[0m nu-ansi-term v0.46.0
[1m[32m   Compiling[0m dlib v0.5.2
[1m[32m   Compiling[0m async-executor v1.13.1
[1m[32m   Compiling[0m is-wsl v0.4.0
[1m[32m   Compiling[0m ico v0.3.0
[1m[32m   Compiling[0m async-fs v2.1.2
[1m[32m   Compiling[0m axum-core v0.3.4
[1m[32m   Compiling[0m axum v0.6.20
[1m[32m   Compiling[0m time v0.3.37
[1m[32m   Compiling[0m crypto-common v0.1.6
[1m[32m   Compiling[0m block-buffer v0.10.4
[1m[32m   Compiling[0m anstream v0.6.18
[1m[32m   Compiling[0m xdg-home v1.3.0
[1m[32m   Compiling[0m async-broadcast v0.7.2
[1m[32m   Compiling[0m rustls-pemfile v2.2.0
[1m[32m   Compiling[0m const-random v0.1.18
[1m[32m   Compiling[0m digest v0.10.7
[1m[32m   Compiling[0m sharded-slab v0.1.7
[1m[32m   Compiling[0m tracing-log v0.2.0
[1m[32m   Compiling[0m thread_local v1.1.8
[1m[32m   Compiling[0m ordered-stream v0.2.0
[1m[32m   Compiling[0m dlv-list v0.5.2
[1m[32m   Compiling[0m rfd v0.15.2
[1m[32m   Compiling[0m clap_lex v0.7.4
[1m[32m   Compiling[0m hashbrown v0.14.5
[1m[32m   Compiling[0m arrayvec v0.7.6
[1m[32m   Compiling[0m fontconfig v0.9.0
[1m[32m   Compiling[0m hex v0.4.3
[1m[32m   Compiling[0m sha2 v0.10.8
[1m[32m   Compiling[0m ipnet v2.11.0
[1m[32m   Compiling[0m pathdiff v0.2.3
[1m[32m   Compiling[0m open v5.3.2
[1m[32m   Compiling[0m filetime v0.2.25
[1m[32m   Compiling[0m clap_builder v4.5.27
[1m[32m   Compiling[0m ringbuf v0.4.7
[1m[32m   Compiling[0m trim-in-place v0.1.7
[1m[32m   Compiling[0m utf8-width v0.1.7
[1m[32m   Compiling[0m shared_child v1.0.1
[1m[32m   Compiling[0m os_pipe v1.2.1
[1m[32m   Compiling[0m colored v2.2.0
[1m[32m   Compiling[0m fern v0.7.1
[1m[32m   Compiling[0m minisign-verify v0.2.3
[1m[32m   Compiling[0m sys-locale v0.3.2
[1m[32m   Compiling[0m data-url v0.3.1
[1m[32m   Compiling[0m ordered-multimap v0.7.3
[1m[32m   Compiling[0m byte-unit v5.1.6
[1m[32m   Compiling[0m regex-automata v0.1.10
[1m[32m   Compiling[0m rust-ini v0.21.1
[1m[32m   Compiling[0m regex v1.11.1
[1m[32m   Compiling[0m matchers v0.1.0
[1m[32m   Compiling[0m synstructure v0.13.1
[1m[32m   Compiling[0m darling_core v0.20.10
[1m[32m   Compiling[0m serde_derive_internals v0.29.1
[1m[32m   Compiling[0m cssparser v0.27.2
[1m[32m   Compiling[0m html5ever v0.26.0
[1m[32m   Compiling[0m serialize-to-javascript-impl v0.1.1
[1m[32m   Compiling[0m serde_derive v1.0.217
[1m[32m   Compiling[0m zerocopy-derive v0.7.35
[1m[32m   Compiling[0m zerofrom-derive v0.1.5
[1m[32m   Compiling[0m yoke-derive v0.7.5
[1m[32m   Compiling[0m zerovec-derive v0.10.3
[1m[32m   Compiling[0m displaydoc v0.2.5
[1m[32m   Compiling[0m icu_provider_macros v1.5.0
[1m[32m   Compiling[0m thiserror-impl v1.0.69
[1m[32m   Compiling[0m cssparser-macros v0.6.1
[1m[32m   Compiling[0m thiserror-impl v2.0.11
[1m[32m   Compiling[0m derive_more v0.99.18
[1m[32m   Compiling[0m schemars_derive v0.8.21
[1m[32m   Compiling[0m ctor v0.2.9
[1m[32m   Compiling[0m futures-macro v0.3.31
[1m[32m   Compiling[0m tracing-attributes v0.1.28
[1m[32m   Compiling[0m tokio-macros v2.5.0
[1m[32m   Compiling[0m dlopen2_derive v0.4.0
[1m[32m   Compiling[0m serde_repr v0.1.19
[1m[32m   Compiling[0m async-trait v0.1.86
[1m[32m   Compiling[0m enumflags2_derive v0.7.11
[1m[32m   Compiling[0m pin-project-internal v1.1.8
[1m[32m   Compiling[0m prost-derive v0.12.6
[1m[32m   Compiling[0m async-stream-impl v0.3.6
[1m[32m   Compiling[0m clap v4.5.27
[1m[32m   Compiling[0m async-stream v0.3.6
[1m[32m   Compiling[0m dlopen2 v0.7.0
[1m[32m   Compiling[0m tokio v1.43.0
[1m[32m   Compiling[0m darling_macro v0.20.10
[1m[32m   Compiling[0m zerocopy v0.7.35
[1m[32m   Compiling[0m futures-util v0.3.31
[1m[32m   Compiling[0m ppv-lite86 v0.2.20
[1m[32m   Compiling[0m zerofrom v0.1.5
[1m[32m   Compiling[0m pin-project v1.1.8
[1m[32m   Compiling[0m yoke v0.7.5
[1m[32m   Compiling[0m font-enumeration v0.9.0
[1m[32m   Compiling[0m tracing v0.1.41
[1m[32m   Compiling[0m zerovec v0.10.4
[1m[32m   Compiling[0m rand_chacha v0.3.1
[1m[32m   Compiling[0m rand_chacha v0.2.2
[1m[32m   Compiling[0m tracing-subscriber v0.3.19
[1m[32m   Compiling[0m prost v0.12.6
[1m[32m   Compiling[0m rand v0.7.3
[1m[32m   Compiling[0m rand v0.8.5
[1m[32m   Compiling[0m darling v0.20.10
[1m[32m   Compiling[0m serde_with_macros v3.12.0
[1m[32m   Compiling[0m prost-types v0.12.6
[1m[32m   Compiling[0m phf_generator v0.11.3
[1m[32m   Compiling[0m phf_generator v0.10.0
[1m[32m   Compiling[0m phf_generator v0.8.0
[1m[32m   Compiling[0m tinystr v0.7.6
[1m[32m   Compiling[0m icu_collections v1.5.0
[1m[32m   Compiling[0m phf_codegen v0.10.0
[1m[32m   Compiling[0m string_cache_codegen v0.5.3
[1m[32m   Compiling[0m phf_codegen v0.8.0
[1m[32m   Compiling[0m phf_macros v0.8.0
[1m[32m   Compiling[0m phf_macros v0.11.3
[1m[32m   Compiling[0m selectors v0.22.0
[1m[32m   Compiling[0m icu_locid v1.5.0
[1m[32m   Compiling[0m markup5ever v0.11.0
[1m[32m   Compiling[0m icu_provider v1.5.0
[1m[32m   Compiling[0m icu_locid_transform v1.5.0
[1m[32m   Compiling[0m futures-executor v0.3.31
[1m[32m   Compiling[0m http-body-util v0.1.2
[1m[32m   Compiling[0m phf v0.8.0
[1m[32m   Compiling[0m phf v0.11.3
[1m[32m   Compiling[0m futures v0.3.31
[1m[32m   Compiling[0m read-progress-stream v1.0.0
[1m[32m   Compiling[0m icu_properties v1.5.1
[1m[32m   Compiling[0m rustls-webpki v0.102.8
[1m[32m   Compiling[0m toml_datetime v0.6.8
[1m[32m   Compiling[0m serde_spanned v0.6.8
[1m[32m   Compiling[0m uuid v1.12.1
[1m[32m   Compiling[0m string_cache v0.8.8
[1m[32m   Compiling[0m erased-serde v0.4.5
[1m[32m   Compiling[0m cargo-platform v0.1.9
[1m[32m   Compiling[0m serde_with v3.12.0
[1m[32m   Compiling[0m zvariant_utils v3.1.0
[1m[32m   Compiling[0m enumflags2 v0.7.11
[1m[32m   Compiling[0m neli-proc-macros v0.1.4
[1m[32m   Compiling[0m toml_edit v0.22.23
[1m[32m   Compiling[0m toml_edit v0.19.15
[1m[32m   Compiling[0m toml_edit v0.20.7
[1m[32m   Compiling[0m rustc_version v0.4.1
[1m[32m   Compiling[0m tokio-util v0.7.13
[1m[32m   Compiling[0m tokio-io-timeout v1.2.0
[1m[32m   Compiling[0m tokio-stream v0.1.17
[1m[32m   Compiling[0m tower v0.5.2
[1m[32m   Compiling[0m bitflags v2.8.0
[1m[32m   Compiling[0m dpi v0.1.1
[1m[32m   Compiling[0m serde_urlencoded v0.7.1
[1m[32m   Compiling[0m os_info v3.9.2
[1m[32m   Compiling[0m cfb v0.7.3
[1m[32m   Compiling[0m keyboard-types v0.7.0
[1m[32m   Compiling[0m field-offset v0.3.6
[1m[32m   Compiling[0m tower-http v0.4.4
[1m[32m   Compiling[0m serde-untagged v0.1.6
[1m[32m   Compiling[0m h2 v0.3.26
[1m[32m   Compiling[0m h2 v0.4.7
[1m[32m   Compiling[0m tower v0.4.13
[1m[32m   Compiling[0m infer v0.16.0
[1m[32m   Compiling[0m jsonptr v0.6.3
[1m[32m   Compiling[0m cargo_metadata v0.19.1
[1m[32m   Compiling[0m json-patch v3.0.1
[1m[32m   Compiling[0m icu_normalizer v1.5.0
[1m[32m   Compiling[0m serialize-to-javascript v0.1.1
[1m[32m   Compiling[0m neli v0.6.5
[1m[32m   Compiling[0m proc-macro-crate v2.0.0
[1m[32m   Compiling[0m kuchikiki v0.8.2
[1m[32m   Compiling[0m idna_adapter v1.2.0
[1m[32m   Compiling[0m idna v1.0.3
[1m[32m   Compiling[0m toml v0.7.8
[1m[32m   Compiling[0m proc-macro-crate v1.3.1
[1m[32m   Compiling[0m toml v0.8.19
[1m[32m   Compiling[0m url v2.5.4
[1m[32m   Compiling[0m proc-macro-crate v3.2.0
[1m[32m   Compiling[0m glib-macros v0.18.5
[1m[32m   Compiling[0m system-deps v6.2.2
[1m[32m   Compiling[0m embed-resource v2.5.1
[1m[32m   Compiling[0m cargo_toml v0.21.0
[1m[32m   Compiling[0m gtk3-macros v0.18.2
[1m[32m   Compiling[0m tauri-winres v0.1.1
[1m[32m   Compiling[0m urlpattern v0.3.0
[1m[32m   Compiling[0m zvariant_derive v5.2.0
[1m[32m   Compiling[0m publicsuffix v2.3.0
[1m[32m   Compiling[0m glib-sys v0.18.1
[1m[32m   Compiling[0m gobject-sys v0.18.0
[1m[32m   Compiling[0m gio-sys v0.18.1
[1m[32m   Compiling[0m gdk-sys v0.18.2
[1m[32m   Compiling[0m cairo-sys-rs v0.18.2
[1m[32m   Compiling[0m gdk-pixbuf-sys v0.18.0
[1m[32m   Compiling[0m atk-sys v0.18.2
[1m[32m   Compiling[0m pango-sys v0.18.0
[1m[32m   Compiling[0m gtk-sys v0.18.2
[1m[32m   Compiling[0m soup3-sys v0.5.0
[1m[32m   Compiling[0m javascriptcore-rs-sys v1.1.1
[1m[32m   Compiling[0m webkit2gtk-sys v2.0.1
[1m[32m   Compiling[0m gdkx11-sys v0.18.2
[1m[32m   Compiling[0m cookie_store v0.21.1
[1m[32m   Compiling[0m local-ip-address v0.5.7
[1m[32m   Compiling[0m tauri-utils v2.1.1
[1m[32m   Compiling[0m tokio-rustls v0.26.1
[1m[32m   Compiling[0m zvariant v5.2.0
[1m[32m   Compiling[0m polling v3.7.4
[1m[32m   Compiling[0m xattr v1.4.0
[1m[32m   Compiling[0m gethostname v0.5.0
[1m[32m   Compiling[0m tempfile v3.16.0
[1m[32m   Compiling[0m tar v0.4.43
[1m[32m   Compiling[0m async-io v2.4.0
[1m[32m   Compiling[0m hyper v0.14.32
[1m[32m   Compiling[0m hyper v1.6.0
[1m[32m   Compiling[0m async-signal v0.2.10
[1m[32m   Compiling[0m async-process v2.3.0
[1m[32m   Compiling[0m glib v0.18.5
[1m[32m   Compiling[0m gdkwayland-sys v0.18.2
[1m[32m   Compiling[0m zbus_names v4.1.1
[1m[32m   Compiling[0m hyper-util v0.1.10
[1m[32m   Compiling[0m zbus_macros v5.3.1
[1m[32m   Compiling[0m tauri-plugin v2.0.4
[1m[32m   Compiling[0m tauri-build v2.0.5
[1m[32m   Compiling[0m tauri-codegen v2.0.4
[1m[32m   Compiling[0m hyper-rustls v0.27.5
[1m[32m   Compiling[0m reqwest v0.12.12
[1m[32m   Compiling[0m tauri v2.2.5
[1m[32m   Compiling[0m tauri-macros v2.0.4
[1m[32m   Compiling[0m tauri-plugin-fs v2.2.0
[1m[32m   Compiling[0m tauri-plugin-updater v2.4.0
[1m[32m   Compiling[0m tauri-plugin-process v2.2.0
[1m[32m   Compiling[0m tauri-plugin-haptics v2.2.3
[1m[32m   Compiling[0m tauri-plugin-log v2.2.1
[1m[32m   Compiling[0m tauri-plugin-os v2.2.0
[1m[32m   Compiling[0m tauri-plugin-dialog v2.2.0
[1m[32m   Compiling[0m tauri-plugin-window-state v2.2.1
[1m[32m   Compiling[0m tauri-plugin-devtools v2.0.0
[1m[32m   Compiling[0m tauri-plugin-safari-auth v0.1.0 (/build/source/apps/readest-app/src-tauri/plugins/tauri-plugin-safari-auth)
[1m[32m   Compiling[0m tauri-plugin-cli v2.2.0
[1m[32m   Compiling[0m tauri-plugin-sign-in-with-apple v1.0.2
[1m[32m   Compiling[0m tauri-plugin-deep-link v2.2.0
[1m[32m   Compiling[0m tauri-plugin-opener v2.2.5
[1m[32m   Compiling[0m tauri-plugin-oauth v2.0.0
[1m[32m   Compiling[0m tauri-plugin-shell v2.2.0
[1m[32m   Compiling[0m tauri-plugin-http v2.3.0
[1m[32m   Compiling[0m Readest v0.2.1 (/build/source/apps/readest-app/src-tauri)
[1m[32m   Compiling[0m zbus v5.3.1
[1m[32m   Compiling[0m hyper-timeout v0.4.1
[1m[32m   Compiling[0m tonic v0.10.2
[1m[32m   Compiling[0m cairo-rs v0.18.5
[1m[32m   Compiling[0m atk v0.18.2
[1m[32m   Compiling[0m javascriptcore-rs v1.1.2
[1m[32m   Compiling[0m devtools-wire-format v0.5.2
[1m[32m   Compiling[0m tonic-web v0.10.2
[1m[32m   Compiling[0m tonic-health v0.10.2
[1m[32m   Compiling[0m devtools-core v0.3.5
[1m[32m   Compiling[0m gdk-pixbuf v0.18.5
[1m[32m   Compiling[0m pango v0.18.3
[1m[32m   Compiling[0m soup3 v0.5.0
[1m[32m   Compiling[0m gdk v0.18.2
[1m[32m   Compiling[0m gdkx11 v0.18.2
[1m[32m   Compiling[0m webkit2gtk v2.0.1
[1m[32m   Compiling[0m tao v0.31.1
[1m[32m   Compiling[0m muda v0.15.3
[1m[32m   Compiling[0m tauri-plugin-single-instance v2.2.1
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 3m 56s
    [1m[32mBuilt[0m application at: /build/source/apps/readest-app/target/x86_64-unknown-linux-gnu/release/readest
    [1m[32mBundling[0m readest_0.9.19_amd64.deb (/build/source/apps/readest-app/target/x86_64-unknown-linux-gnu/release/bundle/deb/readest_0.9.19_amd64.deb)
    [1m[32mFinished[0m 1 bundle at:
        /build/source/apps/readest-app/target/x86_64-unknown-linux-gnu/release/bundle/deb/readest_0.9.19_amd64.deb

    [1m[31mError[0m A public key has been found, but no private key. Make sure to set `TAURI_SIGNING_PRIVATE_KEY` environment variable.
```
