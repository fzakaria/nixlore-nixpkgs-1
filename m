From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Fri, 14 Feb 2025 08:27:07 +0000
Message-ID: <381980.c2658580673@nixpkgs.nixlore.dev>
In-Reply-To: <381980@nixpkgs.nixlore.dev>
References: <381980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381980#issuecomment-2658580673
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6a9bx1viknibvpss5rqdlw2mx305aay3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Configuring pnpm store
Installing dependencies
Scope: all 77 workspace projects
Lockfile is up to date, resolution step is skipped
Progress: resolved [96m1[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
[1APackages: [32m+1617[39m[0K

Progress: resolved [96m1[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m1617[39m, reused [96m14[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m1617[39m, reused [96m259[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m1617[39m, reused [96m531[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m1617[39m, reused [96m806[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m1617[39m, reused [96m990[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m1617[39m, reused [96m1285[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m1617[39m, reused [96m1599[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m1617[39m, reused [96m1607[39m, downloaded [96m0[39m, added [96m106[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m352[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m556[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m802[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m904[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m1086[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m1245[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m1495[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m1612[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m1614[39m
[1AProgress: resolved [96m1617[39m, reused [96m1609[39m, downloaded [96m0[39m, added [96m1617[39m, done

[96mdependencies:[39m
[32m+[39m @actions/artifact [90m2.0.1[39m
[32m+[39m @changesets/changelog-github [90m0.5.0[39m
[32m+[39m @changesets/cli [90m2.27.1[39m
[32m+[39m @changesets/parse [90m0.4.0[39m
[32m+[39m @cloudflare/workers-types [90m4.20240925.0[39m
[32m+[39m @ianvs/prettier-plugin-sort-imports [90m4.2.1[39m
[32m+[39m @manypkg/cli [90m0.21.4[39m
[32m+[39m @turbo/gen [90m1.10.14[39m
[32m+[39m @types/node [90m20.8.3[39m
[32m+[39m @vue/compiler-sfc [90m3.3.4[39m
[32m+[39m cross-env [90m7.0.3[39m
[32m+[39m dotenv-cli [90m7.3.0[39m
[32m+[39m esbuild [90m0.17.19[39m
[32m+[39m esbuild-register [90m3.5.0[39m
[32m+[39m jsonc-parser [90m3.2.0[39m
[32m+[39m prettier [90m3.2.5[39m
[32m+[39m prettier-plugin-packagejson [90m2.2.18[39m
[32m+[39m rimraf [90m5.0.1[39m
[32m+[39m tree-kill [90m1.2.2[39m
[32m+[39m turbo [90m1.10.14[39m
[32m+[39m typescript [90m5.5.2[39m
[32m+[39m vite [90m5.0.12[39m
[32m+[39m vitest [90m2.1.1[39m

Done in 4.6s
Patching scripts
patching script interpreter paths in node_modules/@actions node_modules/@changesets node_modules/@cloudflare node_modules/@eslint node_modules/@eslint-community node_modules/@ianvs node_modules/@manypkg node_modules/@turbo node_modules/@types node_modules/@typescript-eslint node_modules/@vue node_modules/cross-env node_modules/dotenv-cli node_modules/esbuild node_modules/esbuild-register node_modules/eslint node_modules/eslint-config-prettier node_modules/eslint-config-turbo node_modules/eslint-import-resolver-node node_modules/eslint-module-utils node_modules/eslint-plugin-es node_modules/eslint-plugin-import node_modules/eslint-plugin-no-only-tests node_modules/eslint-plugin-prettier node_modules/eslint-plugin-react node_modules/eslint-plugin-react-hooks node_modules/eslint-plugin-turbo node_modules/eslint-plugin-unused-imports node_modules/eslint-rule-composer node_modules/eslint-scope node_modules/eslint-utils node_modules/eslint-visitor-keys node_modules/jsonc-parser node_modules/prettier node_modules/prettier-linter-helpers node_modules/prettier-plugin-packagejson node_modules/rimraf node_modules/tree-kill node_modules/turbo node_modules/typescript node_modules/vite node_modules/vitest node_modules/.bin node_modules/.modules.yaml node_modules/.pnpm
node_modules/.bin/cross-env-shell: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/dotenv: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/tree-kill: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/cross-env: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/vitest: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/manypkg: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/changeset: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/eslint-config-prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/turbo: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.bin/gen: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vitest@2.1.1_@types+node@20.8.3_@vitest+ui@1.6.0_msw@2.3.0_typescript@5.5.4__supports-color@9.2.2/node_modules/vitest/vitest.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vitest@2.1.1_@types+node@20.8.3_@vitest+ui@1.6.0_msw@2.3.0_typescript@5.5.4__supports-color@9.2.2/node_modules/vitest/node_modules/.bin/vite-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vitest@2.1.1_@types+node@20.8.3_@vitest+ui@1.6.0_msw@2.3.0_typescript@5.5.4__supports-color@9.2.2/node_modules/vitest/node_modules/.bin/why-is-node-running: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vitest@2.1.1_@types+node@20.8.3_@vitest+ui@1.6.0_msw@2.3.0_typescript@5.5.4__supports-color@9.2.2/node_modules/vitest/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/msw@2.3.0_typescript@5.5.4/node_modules/msw/cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/msw@2.3.0_typescript@5.5.4/node_modules/msw/node_modules/.bin/msw: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/msw@2.3.0_typescript@5.5.4/node_modules/msw/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/msw@2.3.0_typescript@5.5.4/node_modules/msw/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vitest+mocker@2.1.1_@vitest+spy@2.1.1_msw@2.3.0_typescript@5.5.4__vite@5.0.12_@types+node@20.8.3_/node_modules/@vitest/mocker/node_modules/.bin/msw: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vitest+mocker@2.1.1_@vitest+spy@2.1.1_msw@2.3.0_typescript@5.5.4__vite@5.0.12_@types+node@20.8.3_/node_modules/@vitest/mocker/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/run-script-os@1.1.6/node_modules/run-script-os/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/esbuild@0.19.12/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/esbuild@0.19.12/node_modules/esbuild/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript@5.5.4/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/typescript@5.5.4/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vite@5.0.12_@types+node@20.8.3/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vite@5.0.12_@types+node@20.8.3/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite@5.0.12_@types+node@20.8.3/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/nanoid@3.3.7/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/postcss@8.4.33/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/rollup@4.9.6/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vite-node@2.1.1_@types+node@20.8.3_supports-color@9.2.2/node_modules/vite-node/vite-node.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vite-node@2.1.1_@types+node@20.8.3_supports-color@9.2.2/node_modules/vite-node/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/why-is-node-running@2.3.0/node_modules/why-is-node-running/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@vitest+ui@1.6.0_vitest@2.1.1/node_modules/@vitest/ui/node_modules/.bin/vitest: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/concurrently@8.2.2/node_modules/concurrently/dist/bin/concurrently.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/concurrently@8.2.2/node_modules/concurrently/node_modules/.bin/tree-kill: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/tree-kill@1.2.2/node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/prebuild-install@7.1.2/node_modules/prebuild-install/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/prebuild-install@7.1.2/node_modules/prebuild-install/node_modules/.bin/rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/nan@2.18.0/node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/node_modules/.bin/prebuild-install: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/semver@7.5.4/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/node-abi@3.62.0/node_modules/node-abi/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/rc@1.2.8/node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint+parser@6.10.0_eslint@8.57.0_typesc_yokw5nmpd5f4ljhbv3jlosv4am/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint+parser@6.10.0_eslint@8.57.0_typesc_yokw5nmpd5f4ljhbv3jlosv4am/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint+parser@6.10.0_eslint@8.57.0_typesc_yokw5nmpd5f4ljhbv3jlosv4am/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint+parser@6.10.0_eslint@8.57.0_typesc_yokw5nmpd5f4ljhbv3jlosv4am/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.10.0_eslint@8.57.0_typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.10.0_eslint@8.57.0_typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.10.0_eslint@8.57.0_typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@6.10.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@6.10.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@6.10.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@eslint+eslintrc@2.1.4/node_modules/@eslint/eslintrc/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-api-utils@1.0.3_typescript@5.5.4/node_modules/ts-api-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-api-utils@1.0.3_typescript@5.5.4/node_modules/ts-api-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@eslint-community+eslint-utils@4.4.0_eslint@8.57.0/node_modules/@eslint-community/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint@8.57.0/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/eslint@8.57.0/node_modules/eslint/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn@8.11.3/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/espree@9.6.1/node_modules/espree/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/cross-spawn@7.0.3/node_modules/cross-spawn/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn-jsx@5.3.2_acorn@8.11.3/node_modules/acorn-jsx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/flat-cache@3.0.4/node_modules/flat-cache/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/rimraf@3.0.2/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@typescript-eslint+utils@6.10.0_eslint@8.57.0_typescript@5.5.4/node_modules/@typescript-eslint/utils/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@6.10.0_eslint@8.57.0_typescript@5.5.4/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@6.10.0_eslint@8.57.0_typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@6.10.0_eslint@8.57.0_typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@6.10.0_eslint@8.57.0_typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/esbuild@0.17.19/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/esbuild@0.17.19/node_modules/esbuild/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/degit@2.8.4/node_modules/degit/degit: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/glob@10.3.10/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@babel+parser@7.22.5/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/is-wsl@2.2.0/node_modules/is-wsl/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/is-docker@2.2.1/node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/recast@0.22.0/node_modules/recast/example/add-braces: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/recast@0.22.0/node_modules/recast/example/generic-identity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/recast@0.22.0/node_modules/recast/example/identity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/recast@0.22.0/node_modules/recast/example/to-while: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/recast@0.22.0/node_modules/recast/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/recast@0.22.0/node_modules/recast/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/open@8.4.0/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/open@8.4.0/node_modules/open/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/esprima@4.0.1/node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/esprima@4.0.1/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vite-tsconfig-paths@4.2.0_typescript@5.5.4_vite@5.0.12_@types+node@20.8.3_/node_modules/vite-tsconfig-paths/node_modules/.bin/tsconfck: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite-tsconfig-paths@4.2.0_typescript@5.5.4_vite@5.0.12_@types+node@20.8.3_/node_modules/vite-tsconfig-paths/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/semver@7.5.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/tsconfck@2.1.1_typescript@5.5.4/node_modules/tsconfck/bin/tsconfck.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/tsconfck@2.1.1_typescript@5.5.4/node_modules/tsconfck/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/tsconfck@2.1.1_typescript@5.5.4/node_modules/tsconfck/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint@8.49.0/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/eslint@8.49.0/node_modules/eslint/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.10.0_eslint@8.49.0_typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.10.0_eslint@8.49.0_typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.10.0_eslint@8.49.0_typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@eslint-community+eslint-utils@4.4.0_eslint@8.49.0/node_modules/@eslint-community/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@eslint+eslintrc@2.1.2/node_modules/@eslint/eslintrc/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-config-turbo@2.1.3_eslint@8.49.0/node_modules/eslint-config-turbo/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-turbo@2.1.3_eslint@8.49.0/node_modules/eslint-plugin-turbo/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.26.0_@typescript-eslint+parser@6.10.0_eslint@8.49.0_typescript@5.5.4__eslint@8.49.0/node_modules/eslint-plugin-import/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.26.0_@typescript-eslint+parser@6.10.0_eslint@8.49.0_typescript@5.5.4__eslint@8.49.0/node_modules/eslint-plugin-import/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-import-resolver-node@0.3.7/node_modules/eslint-import-resolver-node/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/resolve@1.22.2/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/json5@1.0.1/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/eslint-plugin-react@7.33.2_eslint@8.49.0/node_modules/eslint-plugin-react/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-react@7.33.2_eslint@8.49.0/node_modules/eslint-plugin-react/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-react@7.33.2_eslint@8.49.0/node_modules/eslint-plugin-react/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/tsconfig-paths@3.14.1/node_modules/tsconfig-paths/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/loose-envify@1.4.0/node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/prop-types@15.8.1/node_modules/prop-types/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/resolve@2.0.0-next.4/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/semver@6.3.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/eslint-plugin-unused-imports@3.0.0_@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint_2fjbnqr6z3ljtf2oxwez75tsmq/node_modules/eslint-plugin-unused-imports/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-react-hooks@4.6.0_eslint@8.49.0/node_modules/eslint-plugin-react-hooks/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint+parser@6.10.0_eslint@8.49.0_typesc_xjyyaoamuajp2cqcmyncgeejd4/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint+parser@6.10.0_eslint@8.49.0_typesc_xjyyaoamuajp2cqcmyncgeejd4/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint+parser@6.10.0_eslint@8.49.0_typesc_xjyyaoamuajp2cqcmyncgeejd4/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.10.0_@typescript-eslint+parser@6.10.0_eslint@8.49.0_typesc_xjyyaoamuajp2cqcmyncgeejd4/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@6.10.0_eslint@8.49.0_typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@6.10.0_eslint@8.49.0_typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@6.10.0_eslint@8.49.0_typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/mustache@4.2.0/node_modules/mustache/bin/mustache: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@typescript-eslint+utils@6.10.0_eslint@8.49.0_typescript@5.5.4/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@6.10.0_eslint@8.49.0_typescript@5.5.4/node_modules/@typescript-eslint/utils/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/mime@3.0.0/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ava@6.1.1_@ava+typescript@4.1.0_encoding@0.1.13/node_modules/ava/entrypoints/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ava@6.1.1_@ava+typescript@4.1.0_encoding@0.1.13/node_modules/ava/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ava@6.1.1_@ava+typescript@4.1.0_encoding@0.1.13/node_modules/ava/node_modules/.bin/nft: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vercel+nft@0.26.3_encoding@0.1.13/node_modules/@vercel/nft/out/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@vercel+nft@0.26.3_encoding@0.1.13/node_modules/@vercel/nft/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vercel+nft@0.26.3_encoding@0.1.13/node_modules/@vercel/nft/node_modules/.bin/node-pre-gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vercel+nft@0.26.3_encoding@0.1.13/node_modules/@vercel/nft/node_modules/.bin/node-gyp-build-optional: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vercel+nft@0.26.3_encoding@0.1.13/node_modules/@vercel/nft/node_modules/.bin/node-gyp-build-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vercel+nft@0.26.3_encoding@0.1.13/node_modules/@vercel/nft/node_modules/.bin/node-gyp-build: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@mapbox+node-pre-gyp@1.0.11_encoding@0.1.13/node_modules/@mapbox/node-pre-gyp/bin/node-pre-gyp: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@mapbox+node-pre-gyp@1.0.11_encoding@0.1.13/node_modules/@mapbox/node-pre-gyp/node_modules/.bin/nopt: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@mapbox+node-pre-gyp@1.0.11_encoding@0.1.13/node_modules/@mapbox/node-pre-gyp/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@mapbox+node-pre-gyp@1.0.11_encoding@0.1.13/node_modules/@mapbox/node-pre-gyp/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/make-dir@3.1.0/node_modules/make-dir/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-module-utils@2.8.0_@typescript-eslint+parser@6.10.0_eslint@8.49.0_typescript@5.5.4__es_7pqwbjeryimcpeyshcbqiw6p2u/node_modules/eslint-module-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/nopt@5.0.0/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/gauge@3.0.2/node_modules/gauge/node_modules/.bin/color-support: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/tar@6.1.13/node_modules/tar/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/mkdirp@1.0.4/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/acorn-import-attributes@1.9.2_acorn@8.11.3/node_modules/acorn-import-attributes/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node-gyp-build@4.8.0/node_modules/node-gyp-build/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/node-gyp-build@4.8.0/node_modules/node-gyp-build/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/node-gyp-build@4.8.0/node_modules/node-gyp-build/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/concordance@5.0.4/node_modules/concordance/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/js-yaml@3.14.1/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/js-yaml@3.14.1/node_modules/js-yaml/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/js-yaml@3.14.1/node_modules/js-yaml/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/supertap@3.0.1/node_modules/supertap/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/color-support@1.1.3/node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/acorn@8.10.0/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/workerd@1.20240925.0/node_modules/workerd/bin/workerd: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/workerd@1.20240925.0/node_modules/workerd/lib/main.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/workerd@1.20240925.0/node_modules/workerd/node_modules/.bin/workerd: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/youch@3.2.3/node_modules/youch/node_modules/.bin/mustache: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+api-extractor@7.47.0_@types+node@20.8.3/node_modules/@microsoft/api-extractor/bin/api-extractor: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@microsoft+api-extractor@7.47.0_@types+node@20.8.3/node_modules/@microsoft/api-extractor/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+api-extractor@7.47.0_@types+node@20.8.3/node_modules/@microsoft/api-extractor/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+api-extractor@7.47.0_@types+node@20.8.3/node_modules/@microsoft/api-extractor/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+api-extractor@7.47.0_@types+node@20.8.3/node_modules/@microsoft/api-extractor/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+tsdoc-config@0.17.0/node_modules/@microsoft/tsdoc-config/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/resolve@1.22.8/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@rushstack+node-core-library@5.4.1_@types+node@20.8.3/node_modules/@rushstack/node-core-library/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rushstack+node-core-library@5.4.1_@types+node@20.8.3/node_modules/@rushstack/node-core-library/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rushstack+rig-package@0.5.2/node_modules/@rushstack/rig-package/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript@5.4.2/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/typescript@5.4.2/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/capnpc-ts@0.7.0/node_modules/capnpc-ts/bin/capnpc-ts.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/capnpc-ts@0.7.0/node_modules/capnpc-ts/bin/capnpc-ts.ts: interpreter directive changed from "#!/usr/bin/env -S node -r ts-node/register" to "/nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/env -S /nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node -r ts-node/register"
node_modules/.pnpm/capnpc-ts@0.7.0/node_modules/capnpc-ts/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/capnpc-ts@0.7.0/node_modules/capnpc-ts/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/capnpc-ts@0.7.0/node_modules/capnpc-ts/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/rimraf@5.0.1/node_modules/rimraf/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/rimraf@5.0.1/node_modules/rimraf/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-config-prettier@9.0.0_eslint@8.57.0/node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/eslint-config-prettier@9.0.0_eslint@8.57.0/node_modules/eslint-config-prettier/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-es@4.1.0_eslint@8.57.0/node_modules/eslint-plugin-es/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript@4.2.4/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/typescript@4.2.4/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/prettier@3.2.5/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/eslint-plugin-prettier@5.0.1_eslint-config-prettier@9.0.0_eslint@8.57.0__eslint@8.57.0_prettier@3.2.5/node_modules/eslint-plugin-prettier/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-prettier@5.0.1_eslint-config-prettier@9.0.0_eslint@8.57.0__eslint@8.57.0_prettier@3.2.5/node_modules/eslint-plugin-prettier/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-prettier@5.0.1_eslint-config-prettier@9.0.0_eslint@8.57.0__eslint@8.57.0_prettier@3.2.5/node_modules/eslint-plugin-prettier/node_modules/.bin/eslint-config-prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-module-utils@2.8.0_@typescript-eslint+parser@6.10.0_eslint@8.57.0_typescript@5.5.4__es_fq3l7nl5zva2hk7nji6gh6p5ki/node_modules/eslint-module-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.26.0_@typescript-eslint+parser@6.10.0_eslint@8.57.0_typescript@5.5.4__eslint@8.57.0/node_modules/eslint-plugin-import/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.26.0_@typescript-eslint+parser@6.10.0_eslint@8.57.0_typescript@5.5.4__eslint@8.57.0/node_modules/eslint-plugin-import/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@types+rimraf@4.0.5/node_modules/@types/rimraf/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/is-docker@3.0.0/node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/is-inside-container@1.0.0/node_modules/is-inside-container/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/is-inside-container@1.0.0/node_modules/is-inside-container/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/npx-import@1.1.4/node_modules/npx-import/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/open@9.1.0/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/open@9.1.0/node_modules/open/node_modules/.bin/is-inside-container: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/builtins@5.0.1/node_modules/builtins/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/yarn@1.22.19/node_modules/yarn/bin/yarn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/yarn@1.22.19/node_modules/yarn/bin/yarn.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/yarn@1.22.19/node_modules/yarn/bin/yarnpkg: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/yarn@1.22.19/node_modules/yarn/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/yarn@1.22.19/node_modules/yarn/node_modules/.bin/yarnpkg: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/yarn@1.22.19/node_modules/yarn/node_modules/.bin/yarn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/tsx@3.12.10/node_modules/tsx/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/esbuild@0.18.20/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/esbuild@0.18.20/node_modules/esbuild/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@esbuild-kit+core-utils@3.3.2/node_modules/@esbuild-kit/core-utils/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/esbuild-register@3.5.0_esbuild@0.17.19/node_modules/esbuild-register/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript@5.5.2/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/typescript@5.5.2/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/react-dom@18.3.1_react@18.3.1/node_modules/react-dom/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/scheduler@0.23.2/node_modules/scheduler/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/react@18.3.1/node_modules/react/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/polished@4.2.2/node_modules/polished/.husky/post-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/polished@4.2.2/node_modules/polished/.husky/pre-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+core@7.22.20/node_modules/@babel/core/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+core@7.22.20/node_modules/@babel/core/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+core@7.22.20/node_modules/@babel/core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vitejs+plugin-react@4.0.4_vite@5.0.12_@types+node@20.12.12_/node_modules/@vitejs/plugin-react/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+generator@7.22.15/node_modules/@babel/generator/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/jsesc@2.5.2/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@babel+helper-compilation-targets@7.22.15/node_modules/@babel/helper-compilation-targets/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.22.15/node_modules/@babel/helper-compilation-targets/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/browserslist@4.21.10/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/browserslist@4.21.10/node_modules/browserslist/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/update-browserslist-db@1.0.11_browserslist@4.21.10/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/update-browserslist-db@1.0.11_browserslist@4.21.10/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+traverse@7.22.20/node_modules/@babel/traverse/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+parser@7.22.16/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/json5@2.2.3/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vite@5.0.12_@types+node@20.12.12/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vite@5.0.12_@types+node@20.12.12/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite@5.0.12_@types+node@20.12.12/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite-plugin-dts@4.0.1_@types+node@20.12.12_rollup@4.9.6_typescript@5.5.4_vite@5.0.12_@types+node@20.12.12_/node_modules/vite-plugin-dts/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite-plugin-dts@4.0.1_@types+node@20.12.12_rollup@4.9.6_typescript@5.5.4_vite@5.0.12_@types+node@20.12.12_/node_modules/vite-plugin-dts/node_modules/.bin/api-extractor: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite-plugin-dts@4.0.1_@types+node@20.12.12_rollup@4.9.6_typescript@5.5.4_vite@5.0.12_@types+node@20.12.12_/node_modules/vite-plugin-dts/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite-plugin-dts@4.0.1_@types+node@20.12.12_rollup@4.9.6_typescript@5.5.4_vite@5.0.12_@types+node@20.12.12_/node_modules/vite-plugin-dts/node_modules/.bin/vue-tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite-plugin-dts@4.0.1_@types+node@20.12.12_rollup@4.9.6_typescript@5.5.4_vite@5.0.12_@types+node@20.12.12_/node_modules/vite-plugin-dts/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rushstack+node-core-library@5.5.1_@types+node@20.12.12/node_modules/@rushstack/node-core-library/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rushstack+node-core-library@5.5.1_@types+node@20.12.12/node_modules/@rushstack/node-core-library/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+api-extractor@7.47.4_@types+node@20.12.12/node_modules/@microsoft/api-extractor/bin/api-extractor: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@microsoft+api-extractor@7.47.4_@types+node@20.12.12/node_modules/@microsoft/api-extractor/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+api-extractor@7.47.4_@types+node@20.12.12/node_modules/@microsoft/api-extractor/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+api-extractor@7.47.4_@types+node@20.12.12/node_modules/@microsoft/api-extractor/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@microsoft+api-extractor@7.47.4_@types+node@20.12.12/node_modules/@microsoft/api-extractor/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rushstack+rig-package@0.5.3/node_modules/@rushstack/rig-package/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@rollup+pluginutils@5.1.0_rollup@4.9.6/node_modules/@rollup/pluginutils/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vue+language-core@2.0.29_typescript@5.5.4/node_modules/@vue/language-core/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vue+language-core@2.0.29_typescript@5.5.4/node_modules/@vue/language-core/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+parser@7.25.3/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@vue+compiler-core@3.4.36/node_modules/@vue/compiler-core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/he@1.2.0/node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@vue+compiler-vue2@2.7.16/node_modules/@vue/compiler-vue2/node_modules/.bin/he: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite-plugin-rewrite-all@1.0.1_vite@5.0.12_@types+node@20.12.12_/node_modules/vite-plugin-rewrite-all/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/mlly@1.4.2/node_modules/mlly/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vue-tsc@2.0.29_typescript@5.5.4/node_modules/vue-tsc/bin/vue-tsc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/vue-tsc@2.0.29_typescript@5.5.4/node_modules/vue-tsc/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vue-tsc@2.0.29_typescript@5.5.4/node_modules/vue-tsc/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vue-tsc@2.0.29_typescript@5.5.4/node_modules/vue-tsc/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@cloudflare+util-markdown@1.2.15/node_modules/@cloudflare/util-markdown/node_modules/.bin/marked: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/marked@0.3.19/node_modules/marked/bin/marked: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/warning@4.0.3/node_modules/warning/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@cloudflare+style-provider@3.1.1_@cloudflare+style-const@5.7.3_react@18.3.1__@cloudflare+styl_jvnark5w7kgsffthtyy7t2yodm/node_modules/@cloudflare/style-provider/node_modules/.bin/cssbeautify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/cssbeautify@0.3.1/node_modules/cssbeautify/bin/cssbeautify: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/csslint@1.0.5/node_modules/csslint/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/fela-plugin-validator@11.7.0/node_modules/fela-plugin-validator/node_modules/.bin/csslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/scheduler@0.20.2/node_modules/scheduler/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+template@7.22.15/node_modules/@babel/template/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/lz-string@1.5.0/node_modules/lz-string/bin/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/uuid@9.0.1/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/rimraf@6.0.1/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/rimraf@6.0.1/node_modules/rimraf/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/glob@11.0.0/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@esbuild-plugins+node-globals-polyfill@0.2.3_esbuild@0.17.19/node_modules/@esbuild-plugins/node-globals-polyfill/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@esbuild-plugins+node-modules-polyfill@0.2.2_esbuild@0.17.19/node_modules/@esbuild-plugins/node-modules-polyfill/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/nanoid@3.3.6/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/mkdirp-infer-owner@2.0.0/node_modules/mkdirp-infer-owner/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/send@0.18.0_supports-color@9.2.2/node_modules/send/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/mime@1.6.0/node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/mime@1.6.0/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ink@3.2.0_patch_hash=iiwbcf44d6ccmi6a27ljqs7qce_@types+react@18.3.3_react@18.3.1/node_modules/ink/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/is-ci@2.0.0/node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/react-reconciler@0.26.2_react@18.3.1/node_modules/react-reconciler/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/is-ci@3.0.1/node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/md5-file@5.0.0/node_modules/md5-file/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/typescript@5.3.3/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/typescript@5.3.3/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ts-json-schema-generator@1.5.0/node_modules/ts-json-schema-generator/bin/ts-json-schema-generator: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ts-json-schema-generator@1.5.0/node_modules/ts-json-schema-generator/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-json-schema-generator@1.5.0/node_modules/ts-json-schema-generator/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-json-schema-generator@1.5.0/node_modules/ts-json-schema-generator/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/registry-url@3.1.0/node_modules/registry-url/node_modules/.bin/rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/registry-auth-token@3.3.2/node_modules/registry-auth-token/node_modules/.bin/rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/vitest-websocket-mock@0.3.0_vitest@2.1.1/node_modules/vitest-websocket-mock/node_modules/.bin/vitest: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/semver@5.7.1/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/cross-spawn@6.0.5/node_modules/cross-spawn/node_modules/.bin/which: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/cross-spawn@6.0.5/node_modules/cross-spawn/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/which@1.3.1/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/patch-package@6.5.1/node_modules/patch-package/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/patch-package@6.5.1/node_modules/patch-package/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/patch-package@6.5.1/node_modules/patch-package/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/patch-package@6.5.1/node_modules/patch-package/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/rimraf@2.7.1/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/open@7.4.2/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/open@7.4.2/node_modules/open/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@actions+artifact@2.0.1_encoding@0.1.13/node_modules/@actions/artifact/node_modules/.bin/protoc-gen-twirp_ts: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@actions+artifact@2.0.1_encoding@0.1.13/node_modules/@actions/artifact/node_modules/.bin/protoc-gen-dump: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@actions+artifact@2.0.1_encoding@0.1.13/node_modules/@actions/artifact/node_modules/.bin/protoc-gen-ts: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/uuid@8.3.2/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@actions+core@1.10.1/node_modules/@actions/core/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@azure+core-http@3.0.4_encoding@0.1.13/node_modules/@azure/core-http/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/bottleneck@2.19.5/node_modules/bottleneck/scripts/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/.pnpm/bottleneck@2.19.5/node_modules/bottleneck/scripts/test_all.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/.pnpm/@protobuf-ts+plugin@2.9.3/node_modules/@protobuf-ts/plugin/bin/protoc-gen-dump: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@protobuf-ts+plugin@2.9.3/node_modules/@protobuf-ts/plugin/bin/protoc-gen-ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@protobuf-ts+plugin@2.9.3/node_modules/@protobuf-ts/plugin/node_modules/.bin/protoc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@protobuf-ts+plugin@2.9.3/node_modules/@protobuf-ts/plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@protobuf-ts+plugin@2.9.3/node_modules/@protobuf-ts/plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@protobuf-ts+plugin-framework@2.9.3/node_modules/@protobuf-ts/plugin-framework/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@protobuf-ts+plugin-framework@2.9.3/node_modules/@protobuf-ts/plugin-framework/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript@3.9.10/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/typescript@3.9.10/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@protobuf-ts+protoc@2.9.3/node_modules/@protobuf-ts/protoc/protoc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/crc32-stream@4.0.3/node_modules/crc32-stream/node_modules/.bin/crc32: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/crc-32@1.2.2/node_modules/crc-32/bin/crc32.njs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/twirp-ts@2.5.0_@protobuf-ts+plugin@2.9.3/node_modules/twirp-ts/protoc-gen-twirp_ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/twirp-ts@2.5.0_@protobuf-ts+plugin@2.9.3/node_modules/twirp-ts/node_modules/.bin/protoc-gen-ts: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/twirp-ts@2.5.0_@protobuf-ts+plugin@2.9.3/node_modules/twirp-ts/node_modules/.bin/dot-object: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/twirp-ts@2.5.0_@protobuf-ts+plugin@2.9.3/node_modules/twirp-ts/node_modules/.bin/protoc-gen-dump: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/dot-object@2.1.4/node_modules/dot-object/bin/dot-object: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/unzip-stream@0.3.1/node_modules/unzip-stream/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-poet@4.15.0/node_modules/ts-poet/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/prettier@2.7.1/node_modules/prettier/bin-prettier.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/traverse@0.3.9/node_modules/traverse/examples/stringify.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/mkdirp@0.5.6/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@changesets+cli@2.27.1/node_modules/@changesets/cli/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@changesets+cli@2.27.1/node_modules/@changesets/cli/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@changesets+cli@2.27.1/node_modules/@changesets/cli/node_modules/.bin/tty-table: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@changesets+apply-release-plan@7.0.0/node_modules/@changesets/apply-release-plan/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@changesets+apply-release-plan@7.0.0/node_modules/@changesets/apply-release-plan/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@changesets+get-dependents-graph@2.0.0/node_modules/@changesets/get-dependents-graph/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/read-yaml-file@1.1.0/node_modules/read-yaml-file/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/cross-spawn@5.1.0/node_modules/cross-spawn/node_modules/.bin/which: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@changesets+parse@0.4.0/node_modules/@changesets/parse/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@changesets+assemble-release-plan@6.0.0/node_modules/@changesets/assemble-release-plan/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@changesets+write@0.3.0/node_modules/@changesets/write/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/normalize-package-data@2.5.0/node_modules/normalize-package-data/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/normalize-package-data@2.5.0/node_modules/normalize-package-data/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/load-yaml-file@0.2.0/node_modules/load-yaml-file/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/tty-table@4.2.3/node_modules/tty-table/adapters/terminal-adapter.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/tty-table@4.2.3/node_modules/tty-table/node_modules/.bin/smartwrap: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/smartwrap@2.0.2/node_modules/smartwrap/src/terminal-adapter.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@ianvs+prettier-plugin-sort-imports@4.2.1_@vue+compiler-sfc@3.3.4_prettier@3.2.5/node_modules/@ianvs/prettier-plugin-sort-imports/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@ianvs+prettier-plugin-sort-imports@4.2.1_@vue+compiler-sfc@3.3.4_prettier@3.2.5/node_modules/@ianvs/prettier-plugin-sort-imports/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@ianvs+prettier-plugin-sort-imports@4.2.1_@vue+compiler-sfc@3.3.4_prettier@3.2.5/node_modules/@ianvs/prettier-plugin-sort-imports/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.23.6/node_modules/@babel/helper-compilation-targets/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.23.6/node_modules/@babel/helper-compilation-targets/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+core@7.24.5/node_modules/@babel/core/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+core@7.24.5/node_modules/@babel/core/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+core@7.24.5/node_modules/@babel/core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+generator@7.24.5/node_modules/@babel/generator/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/browserslist@4.23.0/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/browserslist@4.23.0/node_modules/browserslist/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/update-browserslist-db@1.0.16_browserslist@4.23.0/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/update-browserslist-db@1.0.16_browserslist@4.23.0/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+parser@7.24.5/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@babel+template@7.24.0/node_modules/@babel/template/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@babel+traverse@7.24.5/node_modules/@babel/traverse/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vue+compiler-core@3.3.4/node_modules/@vue/compiler-core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vue+compiler-sfc@3.3.4/node_modules/@vue/compiler-sfc/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@vue+reactivity-transform@3.3.4/node_modules/@vue/reactivity-transform/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@manypkg+cli@0.21.4/node_modules/@manypkg/cli/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@manypkg+cli@0.21.4/node_modules/@manypkg/cli/node_modules/.bin/parse-github-url: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@manypkg+cli@0.21.4/node_modules/@manypkg/cli/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/postcss@8.4.24/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/package-json@8.1.1/node_modules/package-json/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/registry-url@6.0.1/node_modules/registry-url/node_modules/.bin/rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/sembear@0.5.2/node_modules/sembear/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/parse-github-url@1.0.2/node_modules/parse-github-url/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@turbo+gen@1.10.14_@types+node@20.8.3_typescript@5.5.2/node_modules/@turbo/gen/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@turbo+gen@1.10.14_@types+node@20.8.3_typescript@5.5.2/node_modules/@turbo/gen/node_modules/.bin/ts-node-cwd: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+gen@1.10.14_@types+node@20.8.3_typescript@5.5.2/node_modules/@turbo/gen/node_modules/.bin/ts-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+gen@1.10.14_@types+node@20.8.3_typescript@5.5.2/node_modules/@turbo/gen/node_modules/.bin/ts-node-esm: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+gen@1.10.14_@types+node@20.8.3_typescript@5.5.2/node_modules/@turbo/gen/node_modules/.bin/ts-node-script: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+gen@1.10.14_@types+node@20.8.3_typescript@5.5.2/node_modules/@turbo/gen/node_modules/.bin/ts-script: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+gen@1.10.14_@types+node@20.8.3_typescript@5.5.2/node_modules/@turbo/gen/node_modules/.bin/ts-node-transpile-only: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+gen@1.10.14_@types+node@20.8.3_typescript@5.5.2/node_modules/@turbo/gen/node_modules/.bin/workspaces: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+workspaces@1.10.14/node_modules/@turbo/workspaces/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/@turbo+workspaces@1.10.14/node_modules/@turbo/workspaces/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+workspaces@1.10.14/node_modules/@turbo/workspaces/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/@turbo+workspaces@1.10.14/node_modules/@turbo/workspaces/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node-plop@0.26.3/node_modules/node-plop/node_modules/.bin/handlebars: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node-plop@0.26.3/node_modules/node-plop/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node-plop@0.26.3/node_modules/node-plop/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/del@5.1.0/node_modules/del/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/handlebars@4.7.8/node_modules/handlebars/bin/handlebars: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/handlebars@4.7.8/node_modules/handlebars/node_modules/.bin/uglifyjs: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/uglify-js@3.17.4/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/escodegen@2.1.0/node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/escodegen@2.1.0/node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/escodegen@2.1.0/node_modules/escodegen/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/escodegen@2.1.0/node_modules/escodegen/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/degenerator@5.0.1/node_modules/degenerator/node_modules/.bin/esgenerate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/degenerator@5.0.1/node_modules/degenerator/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/degenerator@5.0.1/node_modules/degenerator/node_modules/.bin/escodegen: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/degenerator@5.0.1/node_modules/degenerator/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/dist/bin-cwd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/dist/bin-esm.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/dist/bin-script-deprecated.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/dist/bin-script.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/dist/bin-transpile.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-node@10.9.2_@types+node@20.8.3_typescript@5.5.2/node_modules/ts-node/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/cross-env@7.0.3/node_modules/cross-env/src/bin/cross-env-shell.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/cross-env@7.0.3/node_modules/cross-env/src/bin/cross-env.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/dotenv-cli@7.3.0/node_modules/dotenv-cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/sort-package-json@1.57.0/node_modules/sort-package-json/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/prettier-plugin-packagejson@2.2.18_prettier@3.2.5/node_modules/prettier-plugin-packagejson/node_modules/.bin/sort-package-json: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/prettier-plugin-packagejson@2.2.18_prettier@3.2.5/node_modules/prettier-plugin-packagejson/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/turbo@1.10.14/node_modules/turbo/bin/turbo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/.pnpm/node_modules/.bin/run-script-os: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/run-os: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/conc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/concurrently: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/degit: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/mustache: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ava: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/capnpc-ts: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/api-extractor: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/yarn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/yarnpkg: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/lz-string: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-json-schema-generator: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/md5-file: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/msw: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/patch-package: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/prebuild-install: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/protoc-gen-twirp_ts: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/protoc-gen-ts: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/protoc-gen-dump: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/cssbeautify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/parse-github-url: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/workerd: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node-esm: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node-cwd: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/tty-table: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node-script: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node-transpile-only: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-script: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/tsx: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/sort-package-json: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/nft: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/ts-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/vue-tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/why-is-node-running: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/tsconfck: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp-build: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/vite-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/marked: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp-build-optional: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-pre-gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp-build-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/smartwrap: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/protoc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/csslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/dot-object: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/he: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/nopt: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esgenerate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/crc32: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/is-inside-container: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/escodegen: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/color-support: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/handlebars: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/workspaces: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/uglifyjs: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
Finished pnpmConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing

> @cloudflare/workers-shared@0.5.4 build /build/source/packages/workers-shared
> pnpm run clean && pnpm run bundle:asset-worker:prod && pnpm run bundle:router-worker:prod && pnpm run types:emit


> @cloudflare/workers-shared@0.5.4 clean /build/source/packages/workers-shared
> rimraf dist


> @cloudflare/workers-shared@0.5.4 bundle:asset-worker:prod /build/source/packages/workers-shared
> pnpm run bundle:asset-worker --minify && node -r esbuild-register scripts/copy-config-file.ts


> @cloudflare/workers-shared@0.5.4 bundle:asset-worker /build/source/packages/workers-shared
> esbuild asset-worker/src/index.ts --format=esm --bundle --outfile=dist/asset-worker.mjs --sourcemap=external --external:cloudflare:* --minify


  [37mdist/[0m[1masset-worker.mjs[0m       [36m74.2kb[0m
  [37mdist/[0m[1masset-worker.mjs.map[0m  [36m448.0kb[0m

⚡ [32mDone in 19ms[0m

> @cloudflare/workers-shared@0.5.4 bundle:router-worker:prod /build/source/packages/workers-shared
> pnpm run bundle:router-worker --minify


> @cloudflare/workers-shared@0.5.4 bundle:router-worker /build/source/packages/workers-shared
> esbuild router-worker/src/index.ts --format=esm --bundle --outfile=dist/router-worker.mjs --sourcemap=external --minify


  [37mdist/[0m[1mrouter-worker.mjs[0m       [36m66.7kb[0m
  [37mdist/[0m[1mrouter-worker.mjs.map[0m  [36m407.3kb[0m

⚡ [32mDone in 19ms[0m

> @cloudflare/workers-shared@0.5.4 types:emit /build/source/packages/workers-shared
> tsc index.ts --declaration --emitDeclarationOnly --declarationDir ./dist


> miniflare@3.20240925.1 build /build/source/packages/miniflare
> node scripts/build.mjs && pnpm run types:build


> miniflare@3.20240925.1 types:build /build/source/packages/miniflare
> node scripts/types.mjs tsconfig.json && node scripts/types.mjs src/workers/tsconfig.json


Bundling types...
Analysis will use the bundled TypeScript version 5.4.2
*** The target project appears to use TypeScript 5.5.2 which is newer than the bundled compiler engine; consider upgrading API Extractor.
[36mWriting package typings: /build/source/packages/miniflare/dist/src/index.d.ts[39m

[32mBundled types with 0 error(s) and 0 warning(s)[39m

> wrangler@3.80.1 build /build/source/packages/wrangler
> pnpm run clean && pnpm run bundle && pnpm run emit-types && pnpm run generate-json-schema


> wrangler@3.80.1 clean /build/source/packages/wrangler
> rimraf wrangler-dist miniflare-dist emitted-types


> wrangler@3.80.1 bundle /build/source/packages/wrangler
> node -r esbuild-register scripts/bundle.ts


> wrangler@3.80.1 emit-types /build/source/packages/wrangler
> tsc -p tsconfig.emit.json && node -r esbuild-register scripts/emit-types.ts

Analysis will use the bundled TypeScript version 5.4.2
*** The target project appears to use TypeScript 5.5.2 which is newer than the bundled compiler engine; consider upgrading API Extractor.
[36mWriting package typings: /build/source/packages/wrangler/wrangler-dist/cli.d.ts[39m
API Extractor completed successfully

> wrangler@3.80.1 generate-json-schema /build/source/packages/wrangler
> pnpm exec ts-json-schema-generator --no-type-check --path src/config/config.ts --type RawConfig --out config-schema.json

buildPhase completed in 33 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@esbuild+linux-x64@0.19.12/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@rollup+rollup-linux-x64-musl@4.9.6/node_modules/@rollup/rollup-linux-x64-musl/rollup.linux-x64-musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@rollup+rollup-linux-x64-gnu@4.9.6/node_modules/@rollup/rollup-linux-x64-gnu/rollup.linux-x64-gnu.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi102.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi102.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi108.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi108.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi111.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi111.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi115.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi115.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi102.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi102.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi108.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi108.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi111.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi111.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi115.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi115.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-ia32/node.abi102.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-ia32/node.abi108.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-ia32/node.abi111.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-ia32/node.abi115.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi102.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi102.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi108.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi108.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi111.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi111.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi115.musl.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi115.node
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@esbuild+linux-x64@0.17.19/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cloudflare+workerd-linux-64@1.20240925.0/node_modules/@cloudflare/workerd-linux-64/bin/workerd
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@esbuild+linux-x64@0.18.20/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/clipboardy@3.0.0/node_modules/clipboardy/fallbacks/linux/xsel
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/turbo-linux-64@1.10.14/node_modules/turbo-linux-64/bin/go-turbo
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/turbo-linux-64@1.10.14/node_modules/turbo-linux-64/bin/turbo
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/api-extractor: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/concurrently: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/conc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/md5-file: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/miniflare: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/vitest: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/msw: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/ts-json-schema-generator: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/.bin/workerd: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/ava: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/api-extractor: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/capnpc-ts: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/conc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/concurrently: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/eslint-config-prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/.bin/workerd: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/.bin/concurrently: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/.bin/conc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/.bin/vitest: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/f3zsz0qcbxxkvpj3knrz51r4j56055nz-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/s9binflj49abbnza369zv9932m3ck4yc-die-hook/lib'),
          PosixPath('/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/lib'),
          PosixPath('/nix/store/c9xjvhi9x84jdh4ps0gi673jm5393i3b-pnpm-config-hook/lib'),
          PosixPath('/nix/store/ym4gsbb3nwnz7hkiqjkag24xf371fa43-pnpm-9.15.5/lib'),
          PosixPath('/nix/store/q445rxwiic968k333mk23dg56nhvpfhf-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/1bcgrprfwvh8dyxxgnw5kjn7pcbpsfja-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/k0ccjvs1anhawhvrmjbpx7kzjvmzw24m-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/f04zhapn8n8w6yrd35s8sd9qmjp8g9ry-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b9qv2l6dy15jy7pvarzjpn0yl33rdrbc-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/shr47253n0j4c4lpvv6fmlvaq7vfvc3x-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/q84p4jvn5yalz937azdrfbyy32kl5s16-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/vrkxj51s4a1awh7m4p4f1w29wad5s20m-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/hvska22z27wrdhwv5ciraamghmyqvbby-libcxx-19.1.7-dev/lib'),
          PosixPath('/nix/store/94mrhziz0190qdph8afimhqx480nz316-libcxx-19.1.7/lib'),
          PosixPath('/nix/store/zpp3m6ax61j58jrkxpigaj6a3p3qag01-libunwind-19.1.7-dev/lib'),
          PosixPath('/nix/store/bxpn8a2px1ylkgm2a8h6z6170gmidc8n-libunwind-19.1.7/lib'),
          PosixPath('/nix/store/3y87gpr6vc0xalm2fxk07jcghs45y7cr-musl-1.2.5-dev/lib'),
          PosixPath('/nix/store/z3jssmlw8xs2vd27cp21dhn698jwv5dp-musl-1.2.5-bin/lib'),
          PosixPath('/nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib'),
          PosixPath('/nix/store/0avg03163r3lfb56rcdwb0fv0dc3zbaj-libX11-1.8.10-dev/lib'),
          PosixPath('/nix/store/64ia61iphq1ciqlvgra9d9rzfgycfy5k-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/lbhmjp3b61g5gy4vy1gb34qsgrgw720d-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/9r75y0673s5h26q5ibhavvw0mxpzpz39-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib'),
          PosixPath('/nix/store/f3zsz0qcbxxkvpj3knrz51r4j56055nz-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/s9binflj49abbnza369zv9932m3ck4yc-die-hook/lib'),
          PosixPath('/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/lib'),
          PosixPath('/nix/store/c9xjvhi9x84jdh4ps0gi673jm5393i3b-pnpm-config-hook/lib'),
          PosixPath('/nix/store/ym4gsbb3nwnz7hkiqjkag24xf371fa43-pnpm-9.15.5/lib'),
          PosixPath('/nix/store/q445rxwiic968k333mk23dg56nhvpfhf-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/1bcgrprfwvh8dyxxgnw5kjn7pcbpsfja-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/k0ccjvs1anhawhvrmjbpx7kzjvmzw24m-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/f04zhapn8n8w6yrd35s8sd9qmjp8g9ry-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/b9qv2l6dy15jy7pvarzjpn0yl33rdrbc-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/shr47253n0j4c4lpvv6fmlvaq7vfvc3x-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/q84p4jvn5yalz937azdrfbyy32kl5s16-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/lib'),
          PosixPath('/nix/store/vrkxj51s4a1awh7m4p4f1w29wad5s20m-binutils-wrapper-2.43.1/lib'),
          PosixPath('/nix/store/hvska22z27wrdhwv5ciraamghmyqvbby-libcxx-19.1.7-dev/lib'),
          PosixPath('/nix/store/94mrhziz0190qdph8afimhqx480nz316-libcxx-19.1.7/lib'),
          PosixPath('/nix/store/zpp3m6ax61j58jrkxpigaj6a3p3qag01-libunwind-19.1.7-dev/lib'),
          PosixPath('/nix/store/bxpn8a2px1ylkgm2a8h6z6170gmidc8n-libunwind-19.1.7/lib'),
          PosixPath('/nix/store/3y87gpr6vc0xalm2fxk07jcghs45y7cr-musl-1.2.5-dev/lib'),
          PosixPath('/nix/store/z3jssmlw8xs2vd27cp21dhn698jwv5dp-musl-1.2.5-bin/lib'),
          PosixPath('/nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib'),
          PosixPath('/nix/store/0avg03163r3lfb56rcdwb0fv0dc3zbaj-libX11-1.8.10-dev/lib'),
          PosixPath('/nix/store/64ia61iphq1ciqlvgra9d9rzfgycfy5k-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/lbhmjp3b61g5gy4vy1gb34qsgrgw720d-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/9r75y0673s5h26q5ibhavvw0mxpzpz39-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib')],
 'paths': [PosixPath('/nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1')],
 'recursive': True,
 'runtime_dependencies': []}
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@esbuild+linux-x64@0.19.12/node_modules/@esbuild/linux-x64/bin/esbuild because it is statically linked
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@rollup+rollup-linux-x64-musl@4.9.6/node_modules/@rollup/rollup-linux-x64-musl/rollup.linux-x64-musl.node
    libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
    libc.musl-x86_64.so.1 -> found: /nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
setting RPATH to: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib:/nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@rollup+rollup-linux-x64-gnu@4.9.6/node_modules/@rollup/rollup-linux-x64-gnu/rollup.linux-x64-gnu.node
    libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
setting RPATH to: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi102.musl.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi102.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi108.musl.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi108.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi111.musl.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi111.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi115.musl.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm/node.abi115.node because its architecture (ARM) differs from target (x64)
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi102.musl.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
    libc.musl-x86_64.so.1 -> found: /nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib:/nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi102.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi108.musl.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
    libc.musl-x86_64.so.1 -> found: /nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib:/nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi108.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi111.musl.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
    libc.musl-x86_64.so.1 -> found: /nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib:/nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi111.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi115.musl.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
    libc.musl-x86_64.so.1 -> found: /nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib:/nix/store/qs9fqyrqfwk24sjv8y335asf380q7zxa-musl-1.2.5/lib
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-x64/node.abi115.node
    libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-ia32/node.abi102.node because its architecture (x86) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-ia32/node.abi108.node because its architecture (x86) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-ia32/node.abi111.node because its architecture (x86) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-ia32/node.abi115.node because its architecture (x86) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi102.musl.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi102.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi108.musl.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi108.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi111.musl.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi111.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi115.musl.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cdktf+node-pty-prebuilt-multiarch@0.10.1-pre.11/node_modules/@cdktf/node-pty-prebuilt-multiarch/prebuilds/linux-arm64/node.abi115.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@esbuild+linux-x64@0.17.19/node_modules/@esbuild/linux-x64/bin/esbuild because it is statically linked
setting interpreter of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cloudflare+workerd-linux-64@1.20240925.0/node_modules/@cloudflare/workerd-linux-64/bin/workerd
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@cloudflare+workerd-linux-64@1.20240925.0/node_modules/@cloudflare/workerd-linux-64/bin/workerd
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/@esbuild+linux-x64@0.18.20/node_modules/@esbuild/linux-x64/bin/esbuild because it is statically linked
setting interpreter of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/clipboardy@3.0.0/node_modules/clipboardy/fallbacks/linux/xsel
searching for dependencies of /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/clipboardy@3.0.0/node_modules/clipboardy/fallbacks/linux/xsel
    libX11.so.6 -> found: /nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib
setting RPATH to: /nix/store/80r6vnyb23f84b4jx3qdb9spy3f02akk-libX11-1.8.10/lib
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/turbo-linux-64@1.10.14/node_modules/turbo-linux-64/bin/go-turbo because it is statically linked
skipping /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/turbo-linux-64@1.10.14/node_modules/turbo-linux-64/bin/turbo because it is statically linked
auto-patchelf: 0 dependencies could not be satisfied
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/@cloudflare/cli points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/cli
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/@cloudflare/pages-shared points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/pages-shared
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/@cloudflare/eslint-config-worker points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/eslint-config-worker
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler/node_modules/@cloudflare/kv-asset-handler points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/kv-asset-handler
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/miniflare/node_modules/@cloudflare/kv-asset-handler points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/kv-asset-handler
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-shared/node_modules/@cloudflare/eslint-config-worker points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/eslint-config-worker
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/kv-asset-handler points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/kv-asset-handler
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/cli points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/cli
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/pages-shared points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/pages-shared
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/workers-editor-shared points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-editor-shared
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/prerelease-registry points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/prerelease-registry
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/quick-edit points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/quick-edit
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/vitest-pool-workers points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/vitest-pool-workers
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/wrangler-devtools points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/wrangler-devtools
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/@cloudflare/vitest-pool-workers-examples points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/vitest-pool-workers-examples
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/import-wasm-static points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/import-wasm-static
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/isomorphic-random-example points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/isomorphic-random-example
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/rules-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/rules-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/routing-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/routing-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/wasm-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/wasm-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/workers-chat-demo points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/workers-chat-demo
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/solarflare-theme points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/solarflare-theme
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/legacy-site-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/legacy-site-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/sites-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/sites-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/quick-edit-extension points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/quick-edit-extension
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/tools points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/tools
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/additional-modules points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/additional-modules
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/ai-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/ai-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/d1-worker-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/d1-worker-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/do-worker-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/durable-objects-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/entrypoints-rpc-tests points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/entrypoints-rpc-tests
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/external-durable-objects-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/external-durable-objects-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/external-service-bindings-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/external-service-bindings-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/get-platform-proxy-fixture points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/get-platform-proxy
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/import-wasm-example points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/import-wasm-example
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/local-mode-tests points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/local-mode-tests
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/no-bundle-import points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/no-bundle-import
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/node-app-pages points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/node-app-pages
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/nodejs-als-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/nodejs-als-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/nodejs-hybrid-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/nodejs-hybrid-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-d1-shim points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-d1-shim
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-dev-proxy-with-script points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-dev-proxy-with-script
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-functions-wasm-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-functions-wasm-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-functions-with-config-file-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-functions-with-config-file-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-functions-with-routes-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-functions-with-routes-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-nodejs-v2-compat points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-nodejs-v2-compat
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-plugin-example points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-plugin-example
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-proxy-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-proxy-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-simple-assets points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-simple-assets
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-workerjs-and-functions-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-workerjs-and-functions-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-workerjs-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-workerjs-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-workerjs-directory points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-workerjs-directory
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-workerjs-wasm-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-workerjs-wasm-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-workerjs-with-config-file-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-workerjs-with-config-file-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-workerjs-with-routes-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-workerjs-with-routes-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-ws-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-ws-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/ratelimit-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/ratelimit-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/service-bindings-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/service-bindings-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/fixtures-shared points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/shared
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/type-generation-fixture points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/type-generation
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/worker-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/worker-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/unstable_dev points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/unstable_dev
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/worker-ts points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/worker-ts
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/workers-assets-with-user-worker points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/workers-with-assets
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/workers-assets-only points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/workers-with-assets-only
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/devprod-status-bot points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/devprod-status-bot
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/create-cloudflare points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/create-cloudflare
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/edge-preview-authenticated-proxy points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/edge-preview-authenticated-proxy
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/format-errors points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/format-errors
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/playground-preview-worker points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/playground-preview-worker
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/turbo-r2-archive points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/turbo-r2-archive
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/workers-playground points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers-playground
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/workers-assets-config-test points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/asset-config
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/interactive-dev-tests points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/interactive-dev-tests
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-functions-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-functions-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/pages-plugin-mounted-on-root-app points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/fixtures/pages-plugin-mounted-on-root-app
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/.pnpm/node_modules/workers.new points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/workers.new
ERROR: noBrokenSymlinks: the symlink /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/node_modules/@cloudflare/eslint-config-worker points to a missing target /nix/store/q7nhkg284bjh521d6a1z18rqngz2ppf2-wrangler-3.80.1/lib/packages/eslint-config-worker
ERROR: noBrokenSymlinks: found 78 dangling symlinks and 0 reflexive symlinks
```
