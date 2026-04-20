From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excalidraw-app: init at 0.18.0
Date: Mon, 20 Apr 2026 18:26:22 +0000
Message-ID: <421980.c4283301597@nixpkgs.nixlore.dev>
In-Reply-To: <421980@nixpkgs.nixlore.dev>
References: <421980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421980#issuecomment-4283301597
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421980`
Commit: `cf89abfad2c3d709809d7bedb1e80bf65318c2bb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- excalidraw-app

---
### `aarch64-linux`

  :x: 1 package failed to build:

- excalidraw-app

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- excalidraw-app

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- excalidraw-app

---

Error logs: `x86_64-linux`

excalidraw-app
<pre>node_modules/eslint-config-react-app/node_modules/resolve/bin/resolve: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/eslint/bin/eslint.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/eslint/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/esbuild-sass-plugin/node_modules/sass/sass.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/webpack/bin/webpack.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/webpack/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/json5/lib/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
node_modules/sass/sass.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v2210ar51jddnrcx46m53ivv9palc26m-nodejs-24.14.0/bin/node&quot;
finished yarnConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
(node:978) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
error excalidraw-monorepo@: The engine &quot;node&quot; is incompatible with this module. Expected version &quot;18.0.0 - 22.x.x&quot;. Got &quot;24.14.0&quot;
error Commands cannot run with an incompatible environment.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---

Error logs: `aarch64-linux`

excalidraw-app
<pre>node_modules/mime/src/build.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vs8zaq8fvbbjqfg4bzn424kn55sj7s7y-nodejs-24.14.0/bin/node&quot;
node_modules/mime/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vs8zaq8fvbbjqfg4bzn424kn55sj7s7y-nodejs-24.14.0/bin/node&quot;
node_modules/cytoscape/.github/workflows/scripts/new-feature-version.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
node_modules/cytoscape/.github/workflows/scripts/pre_release_test.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
node_modules/cytoscape/.github/workflows/scripts/merge_unstable_to_master.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
node_modules/@typescript-eslint/eslint-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vs8zaq8fvbbjqfg4bzn424kn55sj7s7y-nodejs-24.14.0/bin/node&quot;
node_modules/@typescript-eslint/utils/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vs8zaq8fvbbjqfg4bzn424kn55sj7s7y-nodejs-24.14.0/bin/node&quot;
node_modules/@typescript-eslint/typescript-estree/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vs8zaq8fvbbjqfg4bzn424kn55sj7s7y-nodejs-24.14.0/bin/node&quot;
node_modules/why-is-node-running/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vs8zaq8fvbbjqfg4bzn424kn55sj7s7y-nodejs-24.14.0/bin/node&quot;
node_modules/@size-limit/file/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/vs8zaq8fvbbjqfg4bzn424kn55sj7s7y-nodejs-24.14.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 41 seconds
Running phase: buildPhase
Executing yarnBuildHook
yarn run v1.22.22
(node:978) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
error excalidraw-monorepo@: The engine &quot;node&quot; is incompatible with this module. Expected version &quot;18.0.0 - 22.x.x&quot;. Got &quot;24.14.0&quot;
error Commands cannot run with an incompatible environment.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---

Error logs: `x86_64-darwin`

excalidraw-app
<pre>node_modules/rw/test/encode-string-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/encode-object-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/write-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/cat-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/encoding-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/wc-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/write-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/run-tests: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/70ypbaj273w2kk0nrs4vijizyqgbg48v-nodejs-24.14.0/bin/node&quot;
finished yarnConfigHook
configurePhase completed in 1 minutes 48 seconds
Running phase: buildPhase
Executing yarnBuildHook
yarn run v1.22.22
(node:50987) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
error excalidraw-monorepo@: The engine &quot;node&quot; is incompatible with this module. Expected version &quot;18.0.0 - 22.x.x&quot;. Got &quot;24.14.0&quot;
error Commands cannot run with an incompatible environment.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---

Error logs: `aarch64-darwin`

excalidraw-app
<pre>node_modules/rw/test/encode-string-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/encode-string-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/encode-object-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/write-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/cat-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/encoding-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/wc-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/write-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/rw/test/run-tests: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d5hw52iialz64hvfzfp9qm1gr2fp43kx-nodejs-24.14.0/bin/node&quot;
finished yarnConfigHook
Running phase: buildPhase
Executing yarnBuildHook
yarn run v1.22.22
(node:94459) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
error excalidraw-monorepo@: The engine &quot;node&quot; is incompatible with this module. Expected version &quot;18.0.0 - 22.x.x&quot;. Got &quot;24.14.0&quot;
error Commands cannot run with an incompatible environment.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
