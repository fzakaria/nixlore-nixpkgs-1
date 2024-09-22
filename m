From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.130.9 -> 0.130.13
Date: Sun, 22 Sep 2024 20:31:59 +0000
Message-ID: <343790.c2366952273@nixpkgs.nixlore.dev>
In-Reply-To: <343790@nixpkgs.nixlore.dev>
References: <343790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343790#issuecomment-2366952273
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs
<pre>
Running phase: unpackPhase
unpacking source archive /nix/store/cdcna8090xkp6nhzmn5gzfbmqsaqycdw-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/8iajacxaxrb3pjqv6zl4l289fj9kajq2-npm-deps/package-lock.json
Installing dependencies
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: undefined,
npm warn EBADENGINE   required: { npm: '>=10.0.0', node: '>=22.0.0' },
npm warn EBADENGINE   current: { node: 'v20.17.0', npm: '10.8.2' }
npm warn EBADENGINE }
npm warn deprecated inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
npm warn deprecated @humanwhocodes/config-array@0.11.14: Use @eslint/config-array instead
npm warn deprecated rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
npm warn deprecated abab@2.0.6: Use your platform's native atob() and btoa() methods instead
npm warn deprecated @humanwhocodes/object-schema@2.0.3: Use @eslint/object-schema instead
npm warn deprecated glob@7.2.3: Glob versions prior to v9 are no longer supported
npm warn deprecated domexception@4.0.0: Use your platform's native DOMException instead
npm warn deprecated shiki-es@0.2.0: Please migrate to https://github.com/antfu/shikiji

added 753 packages, and audited 754 packages in 4s

169 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/@typescript-eslint/typescript-estree/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/@playwright/test/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/markdown-it/bin/markdown-it.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/browserslist-to-esbuild/cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/editorconfig/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/editorconfig/bin/editorconfig: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/eslint-plugin-vue/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/gray-matter/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/histoire/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/jiti/bin/jiti.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/js-beautify/js/src/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/js-beautify/js/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/js-beautify/js/bin/css-beautify.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/js-beautify/js/bin/html-beautify.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/js-beautify/js/bin/js-beautify.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/sh"
node_modules/vite-node/vite-node.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/wait-on/bin/wait-on: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/why-is-node-running/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/playwright-core/lib/utilsBundleImpl/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/sh"
node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash"
node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/regjsparser/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/regjsparser/bin/parser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/rollup-plugin-visualizer/dist/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/vue-eslint-parser/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/vitest/node_modules/vite-node/vite-node.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/vitest/vitest.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/tsconfig-paths/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/playwright/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/@guolao/vue-monaco-editor/node_modules/vue-demi/bin/vue-demi-fix.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
node_modules/@guolao/vue-monaco-editor/node_modules/vue-demi/bin/vue-demi-switch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/w78sh036dyn14f29w8za9ni9syrmwm3q-nodejs-20.17.0/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
npm run build

> build
> vite build

vite v5.4.5 building for production...
✓ 472 modules transformed.
../dist/assets/TopHeader-legacy-CpdQwkIF.js           3.50 kB │ gzip:   1.84 kB
../dist/assets/smoothscroll-legacy-CgPWaVMB.js        4.46 kB │ gzip:   1.67 kB
../dist/assets/Log-legacy-BByBQ7Of.js                11.34 kB │ gzip:   4.68 kB
../dist/assets/ChargingSessions-legacy-IN0V6rNW.js   21.05 kB │ gzip:   6.03 kB
../dist/assets/polyfills-legacy-DC-7tKGt.js          53.84 kB │ gzip:  21.28 kB
../dist/assets/Config-legacy-oDzy7_yq.js            117.46 kB │ gzip:  32.57 kB
../dist/assets/index-legacy-CVB1HV-q.js             822.43 kB │ gzip: 216.64 kB

(!) Some chunks are larger than 800 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
../dist/index.html                                 3.06 kB │ gzip:   1.22 kB
../dist/assets/Montserrat-Bold-Bsf7A8hH.woff2     86.80 kB
../dist/assets/Montserrat-Medium-BttyIOWL.woff2   87.04 kB
../dist/assets/TopHeader-BvJlCROq.css              0.07 kB │ gzip:   0.09 kB
../dist/assets/Log-DeG7ErH8.css                    0.95 kB │ gzip:   0.43 kB
../dist/assets/ChargingSessions-BiuCTtmI.css       1.17 kB │ gzip:   0.41 kB
../dist/assets/Config-D-lyMjZo.css                 4.24 kB │ gzip:   1.25 kB
../dist/assets/index-6ISEwPV8.css                262.55 kB │ gzip:  37.77 kB
../dist/assets/TopHeader-BuCa98Gd.js               3.25 kB │ gzip:   1.69 kB
../dist/assets/smoothscroll-DY25IEHY.js            4.53 kB │ gzip:   1.65 kB
../dist/assets/Log-YON3aZxb.js                    10.45 kB │ gzip:   4.31 kB
../dist/assets/ChargingSessions-BBZZSidR.js       19.90 kB │ gzip:   5.69 kB
../dist/assets/Config-i_DO59ks.js                115.41 kB │ gzip:  32.26 kB
../dist/assets/index-C5COYabp.js                 572.73 kB │ gzip: 186.42 kB
✓ built in 6.89s
Building subPackage .
Building subPackage ./api
Building subPackage ./api/globalconfig
Building subPackage ./api/proto/pb
Building subPackage ./api/store
Building subPackage ./charger
Building subPackage ./charger/connectiq
Building subPackage ./charger/daheimladen
Building subPackage ./charger/easee
Building subPackage ./charger/echarge
Building subPackage ./charger/echarge/ecb1
Building subPackage ./charger/echarge/salia
Building subPackage ./charger/evse
Building subPackage ./charger/go-e
Building subPackage ./charger/keba
Building subPackage ./charger/nrg/ble
Building subPackage ./charger/nrg/connect
Building subPackage ./charger/ocpp
Building subPackage ./charger/openevse
Building subPackage ./charger/openwb
Building subPackage ./charger/openwb/pro
Building subPackage ./charger/pcelectric
Building subPackage ./charger/smaevcharger
Building subPackage ./charger/warp
Building subPackage ./charger/zaptec
Building subPackage ./cmd
Building subPackage ./cmd/configure
Building subPackage ./cmd/detect
Building subPackage ./cmd/detect/tasks
Building subPackage ./cmd/ocpp
Building subPackage ./cmd/shutdown
Building subPackage ./cmd/soc
Building subPackage ./cmd/tools
Building subPackage ./core
Building subPackage ./core/circuit
Building subPackage ./core/coordinator
Building subPackage ./core/keys
Building subPackage ./core/loadpoint
Building subPackage ./core/planner
Building subPackage ./core/prioritizer
Building subPackage ./core/session
Building subPackage ./core/site
Building subPackage ./core/soc
Building subPackage ./core/vehicle
Building subPackage ./core/wrapper
Building subPackage ./hems
Building subPackage ./hems/eebus
Building subPackage ./hems/relay
Building subPackage ./hems/semp
Building subPackage ./meter
Building subPackage ./meter/bosch
Building subPackage ./meter/discovergy
Building subPackage ./meter/fritzdect
Building subPackage ./meter/goodwe
Building subPackage ./meter/homematic
Building subPackage ./meter/homewizard
Building subPackage ./meter/lgpcs
Building subPackage ./meter/mystrom
Building subPackage ./meter/obis
Building subPackage ./meter/shelly
Building subPackage ./meter/tapo
Building subPackage ./meter/tasmota
Building subPackage ./meter/tibber
Building subPackage ./meter/tplink
Building subPackage ./packaging
Building subPackage ./provider
Building subPackage ./provider/golang
Building subPackage ./provider/javascript
Building subPackage ./provider/mqtt
Building subPackage ./provider/pipeline
Building subPackage ./provider/sma
Building subPackage ./push
Building subPackage ./server
Building subPackage ./server/assets
Building subPackage ./server/db
Building subPackage ./server/db/settings
Building subPackage ./server/eebus
Building subPackage ./server/modbus
Building subPackage ./server/oauth2redirect
Building subPackage ./server/updater
Building subPackage ./tariff
Building subPackage ./tariff/amber
Building subPackage ./tariff/awattar
Building subPackage ./tariff/elering
Building subPackage ./tariff/energinet
Building subPackage ./tariff/entsoe
Building subPackage ./tariff/fixed
Building subPackage ./tariff/ngeso
Building subPackage ./tariff/octopus/graphql
Building subPackage ./tariff/octopus/rest
Building subPackage ./tariff/smartenergy
Building subPackage ./templates/definition
Building subPackage ./util
Building subPackage ./util/auth
Building subPackage ./util/cloud
Building subPackage ./util/config
Building subPackage ./util/encode
Building subPackage ./util/jq
Building subPackage ./util/locale
Building subPackage ./util/locale/internal
Building subPackage ./util/logstash
Building subPackage ./util/machine
Building subPackage ./util/modbus
Building subPackage ./util/oauth
Building subPackage ./util/pipe
Building subPackage ./util/registry
Building subPackage ./util/request
Building subPackage ./util/shortrfc3339
Building subPackage ./util/sponsor
Building subPackage ./util/telemetry
Building subPackage ./util/templates
Building subPackage ./util/templates/generate
Building subPackage ./util/test
Building subPackage ./util/transport
Building subPackage ./util/urlvalues
Building subPackage ./vehicle
Building subPackage ./vehicle/aiways
Building subPackage ./vehicle/audi
Building subPackage ./vehicle/audi/etron
Building subPackage ./vehicle/bluelink
Building subPackage ./vehicle/bmw
Building subPackage ./vehicle/fiat
Building subPackage ./vehicle/ford
Building subPackage ./vehicle/ford/autonomic
Building subPackage ./vehicle/ford/connect
Building subPackage ./vehicle/jlr
Building subPackage ./vehicle/mb
Building subPackage ./vehicle/mercedes
Building subPackage ./vehicle/mercedes/pb
Building subPackage ./vehicle/mercedes/pb/protos
Building subPackage ./vehicle/nissan
Building subPackage ./vehicle/niu
Building subPackage ./vehicle/ovms
Building subPackage ./vehicle/polestar
Building subPackage ./vehicle/porsche
Building subPackage ./vehicle/psa
Building subPackage ./vehicle/renault
Building subPackage ./vehicle/renault/gigya
Building subPackage ./vehicle/renault/kamereon
Building subPackage ./vehicle/renault/keys
Building subPackage ./vehicle/saic
Building subPackage ./vehicle/saic/requests
Building subPackage ./vehicle/seat
Building subPackage ./vehicle/seat/cupra
Building subPackage ./vehicle/skoda
Building subPackage ./vehicle/skoda/connect
Building subPackage ./vehicle/skoda/myskoda
Building subPackage ./vehicle/skoda/myskoda/service
Building subPackage ./vehicle/skoda/myskoda/tokenrefreshservice
Building subPackage ./vehicle/smart
Building subPackage ./vehicle/smart/hello
Building subPackage ./vehicle/tesla
Building subPackage ./vehicle/tronity
Building subPackage ./vehicle/vag
Building subPackage ./vehicle/vag/aazsproxy
Building subPackage ./vehicle/vag/cariad
Building subPackage ./vehicle/vag/idkproxy
Building subPackage ./vehicle/vag/loginapps
Building subPackage ./vehicle/vag/mbb
Building subPackage ./vehicle/vag/service
Building subPackage ./vehicle/vag/tokenrefreshservice
Building subPackage ./vehicle/vag/vwidentity
Building subPackage ./vehicle/volvo
Building subPackage ./vehicle/volvo/connected
Building subPackage ./vehicle/vw
Building subPackage ./vehicle/vw/id
Building subPackage ./vehicle/zero
buildPhase completed in 56 seconds
Running phase: checkPhase
ok      github.com/evcc-io/evcc/api     0.002s
[ocpp  ] WARN 2024/09/22 19:55:34 unknown charge point connected: test-3
[ocpp  ] WARN 2024/09/22 19:55:34 unknown charge point connected: test-1
[ocpp  ] WARN 2024/09/22 19:55:34 unknown charge point connected: test-2
[ocpp  ] WARN 2024/09/22 19:55:34 unknown charge point connected: test-4
panic: Log in goroutine after TestOcpp has completed: 2024-09-22 19:55:39 enqueued CALL [485651043, MeterValues]

goroutine 260 [running]:
testing.(*common).logDepth(0xc0009971e0, {0xc000af4a00, 0x3b}, 0x3)
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1029 +0x4c5
testing.(*common).log(...)
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1011
testing.(*common).Log(0xc0009971e0, {0xc000b43bd0?, 0x348f1e0?, 0x1e7e3a3?})
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1052 +0x4a
github.com/evcc-io/evcc/charger.print(0xc0009971e0, {0xc000ae4870, 0x26})
        /build/source/charger/ocpp_test_logger.go:14 +0x92
github.com/evcc-io/evcc/charger.(*ocppLogger).Debugf(0xc000818000, {0x1e870f2?, 0xc000011000?}, {0xc000615440?, 0x100?, 0x1abfcc0?})
        /build/source/charger/ocpp_test_logger.go:19 +0x47
github.com/lorenzodonini/ocpp-go/ocppj.(*Client).SendRequest(0xc0007efe60, {0x21d9580, 0xc000aeaf00})
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocppj/client.go:206 +0x27c
github.com/lorenzodonini/ocpp-go/ocpp1%2e6.(*chargePoint).SendRequest.func1()
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocpp1.6/charge_point.go:222 +0x25
github.com/lorenzodonini/ocpp-go/internal/callbackqueue.(*CallbackQueue).TryQueue(0xc000c12128, {0x1e508c6, 0x4}, 0xc000b43e00, 0xc000ca46c0)
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/internal/callbackqueue/callbackqueue.go:26 +0x157
github.com/lorenzodonini/ocpp-go/ocpp1%2e6.(*chargePoint).SendRequest(0xc000c120b0, {0x21d9580, 0xc000aeaf00})
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocpp1.6/charge_point.go:224 +0x194
github.com/lorenzodonini/ocpp-go/ocpp1%2e6.(*chargePoint).MeterValues(0xc000c120b0, 0x1, {0xc0006153e0, 0x1, 0x1}, {0x0, 0x0, 0x0?})
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocpp1.6/charge_point.go:111 +0xc7
github.com/evcc-io/evcc/charger.(*ocppTestSuite).handleTrigger(0xc0009d6960, {0x22179a8, 0xc000c120b0}, 0x1, {0xc000c04150?, 0x578e40?})
        /build/source/charger/ocpp_test.go:94 +0x1f3
github.com/evcc-io/evcc/charger.(*ocppTestSuite).startChargePoint.func1()
        /build/source/charger/ocpp_test.go:71 +0x73
created by github.com/evcc-io/evcc/charger.(*ocppTestSuite).startChargePoint in goroutine 259
        /build/source/charger/ocpp_test.go:69 +0x538
panic: Log in goroutine after TestOcpp has completed: 2024-09-22 19:55:39 sent JSON message to test-4: [3,"117107786",{}]

goroutine 338 [running]:
testing.(*common).logDepth(0xc0009971e0, {0xc000942410, 0x44}, 0x3)
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1029 +0x4c5
testing.(*common).log(...)
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1011
testing.(*common).Log(0xc0009971e0, {0xc0007d9d10?, 0x348f1e0?, 0x1e7e3a3?})
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1052 +0x4a
github.com/evcc-io/evcc/charger.print(0xc0009971e0, {0xc0009ea630, 0x2f})
        /build/source/charger/ocpp_test_logger.go:14 +0x92
github.com/evcc-io/evcc/charger.(*ocppLogger).Debugf(0xc000818000, {0x1e94524?, 0x12?}, {0xc000c01ea0?, 0x12?, 0x40?})
        /build/source/charger/ocpp_test_logger.go:19 +0x47
github.com/lorenzodonini/ocpp-go/ocppj.(*Server).SendResponse(0xc0007ee090, {0xc000aa8cdd, 0x6}, {0xc0009a7960, 0x9}, {0x21d94e0?, 0x34b51e0?})
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocppj/server.go:203 +0x4e9
github.com/lorenzodonini/ocpp-go/ocpp1%2e6.(*centralSystem).sendResponse(0xc0007ee120, {0xc000aa8cdd, 0x6}, {0x21d94e0, 0x34b51e0}, {0x0?, 0x0?}, {0xc0009a7960, 0x9})
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocpp1.6/central_system.go:443 +0x47e
github.com/lorenzodonini/ocpp-go/ocpp1%2e6.(*centralSystem).handleIncomingRequest.func1()
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocpp1.6/central_system.go:538 +0x8ba
created by github.com/lorenzodonini/ocpp-go/ocpp1%2e6.(*centralSystem).handleIncomingRequest in goroutine 277
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocpp1.6/central_system.go:512 +0x58f
panic: Log in goroutine after TestOcpp has completed: 2024-09-22 19:55:39 test-4 ready to transmit again

goroutine 77 [running]:
testing.(*common).logDepth(0xc0009971e0, {0xc000a752c0, 0x33}, 0x3)
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1029 +0x4c5
testing.(*common).log(...)
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1011
testing.(*common).Log(0xc0009971e0, {0xc0005b7c90?, 0x348f1e0?, 0x1e7e3a3?})
        /nix/store/mi0ybwsm6pmxzv9hsm6bcbqaq1pkf8wh-go-1.23.1/share/go/src/testing/testing.go:1052 +0x4a
github.com/evcc-io/evcc/charger.print(0xc0009971e0, {0xc00075eb40, 0x1e})
        /build/source/charger/ocpp_test_logger.go:14 +0x92
github.com/evcc-io/evcc/charger.(*ocppLogger).Debugf(0xc000818000, {0x1e91db4?, 0xc000aa8cdd?}, {0xc000c50e20?, 0x21d8f80?, 0xc0003b6f01?})
        /build/source/charger/ocpp_test_logger.go:19 +0x47
github.com/lorenzodonini/ocpp-go/ocppj.(*DefaultServerDispatcher).messagePump(0xc0009dbe00)
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocppj/dispatcher.go:556 +0x7e9
created by github.com/lorenzodonini/ocpp-go/ocppj.(*DefaultServerDispatcher).Start in goroutine 76
        /build/source/vendor/github.com/lorenzodonini/ocpp-go/ocppj/dispatcher.go:410 +0x14e
FAIL    github.com/evcc-io/evcc/charger 5.099s
FAIL
</pre>
