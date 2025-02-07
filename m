From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: snyk
Date: Fri, 07 Feb 2025 12:35:47 +0000
Message-ID: <380074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380074
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- build **snyk**

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pxwh39snk8hhg2bk9c29g4yk6yp14ixg-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/qbx1gpml7snxnadipsjrg6nkdz3lamib-snyk-1.1295.2-npm-deps/package-lock.json
Fixing lockfile
Installing dependencies
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: 'snyk@1.1295.2',
npm warn EBADENGINE   required: { node: '^18' },
npm warn EBADENGINE   current: { node: 'v20.18.2', npm: '10.8.2' }
npm warn EBADENGINE }
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: 'shescape@1.6.1',
npm warn EBADENGINE   required: { node: '^10.13.0 || ^12 || ^14 || ^16 || ^18' },
npm warn EBADENGINE   current: { node: 'v20.18.2', npm: '10.8.2' }
npm warn EBADENGINE }
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: 'snyk-mvn-plugin@3.6.1',
npm warn EBADENGINE   required: { node: '^18' },
npm warn EBADENGINE   current: { node: 'v20.18.2', npm: '10.8.2' }
npm warn EBADENGINE }
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: 'snyk-nodejs-plugin@1.3.4',
npm warn EBADENGINE   required: { node: '^18' },
npm warn EBADENGINE   current: { node: 'v20.18.2', npm: '10.8.2' }
npm warn EBADENGINE }
npm warn deprecated read-package-json@7.0.1: This package is no longer supported. Please use @npmcli/package-json instead.
npm warn deprecated rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
npm warn deprecated sourcemap-codec@1.4.8: Please use @jridgewell/sourcemap-codec instead
npm warn deprecated samsam@1.3.0: This package has been deprecated in favour of @sinonjs/samsam
npm warn deprecated @babel/polyfill@7.12.1: 🚨 This package has been deprecated in favor of separate inclusion of a polyfill and regenerator-runtime (when needed). See the @babel/polyfill docs (https://babeljs.io/docs/en/babel-polyfill) for more information.
npm warn deprecated gitlab@10.2.1: The gitlab package has found a new home in the @gitbeaker organization. For the latest gitlab node library, check out @gitbeaker/node. A full list of the features can be found here: https://github.com/jdalrymple/gitbeaker#readme
npm warn deprecated core-js@2.6.12: core-js@<3.23.3 is no longer maintained and not recommended for usage due to the number of issues. Because of the V8 engine whims, feature detection in old core-js versions could cause a slowdown up to 100x even if nothing is polyfilled. Some versions have web compatibility issues. Please, upgrade your dependencies to the actual version of core-js.

added 2131 packages in 7s
patching script interpreter paths in node_modules
node_modules/@babel/core/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@babel/template/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@babel/traverse/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@deepcode/dcignore/generator/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/@snyk/snyk-hex-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@snyk/cocoapods-lockfile-parser/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@snyk/dep-graph/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@snyk/error-catalog-nodejs-public/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@snyk/mix-parser/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@snyk/snyk-cocoapods-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@swimlane/docker-reference/.husky/commit-msg: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/@tapjs/run/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/run/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/run/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/run/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/run/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/run/dist/esm/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/test/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/test/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/test/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/test/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/test/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/test/scripts/build.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/fixture/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/fixture/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@tapjs/fixture/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@types/babel__core/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/anti-trojan-source/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/anti-trojan-source/bin/anti-trojan-source.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/c8/bin/c8.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/cacache/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/conventional-changelog-core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/conventional-changelog-writer/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/conventional-changelog-writer/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/create-jest/bin/create-jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/danger/distribution/commands/danger-ci.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/danger/distribution/commands/danger-init.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/danger/distribution/commands/danger-local.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/danger/distribution/commands/danger-pr.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/danger/distribution/commands/danger-process.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/danger/distribution/commands/danger-reset-status.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/danger/distribution/commands/danger-runner.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/danger/distribution/commands/danger.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/depcheck/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/depcheck/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/depcheck/bin/depcheck.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/dependency-path/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/eslint-plugin-jest/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/execa/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/express/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/express/node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/foreground-child/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/git-semver-tags/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/git-semver-tags/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/global-agent/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/ink/node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/istanbul-lib-instrument/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/istanbul-lib-instrument/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/istanbul-lib-report/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/jest-cli/bin/jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/jest-snapshot/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/node-gyp/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/node-gyp/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/node-gyp/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/node-gyp/gyp/pylib/gyp/__init__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/generator/msvs_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/common_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/easy_xml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/flock_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/input_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/win_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/gyp_main.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/gyp/test_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/npm-package-arg/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/patch-package/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/patch-package/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/pkg/lib-es5/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/pkg-fetch/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/pkg-fetch/lib-es5/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/read-package-json/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/read-package-json/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/read-pkg-up/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/resolve-import/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/serve-static/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/serve-static/node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-cpp-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-docker-plugin/node_modules/@snyk/error-catalog-nodejs-public/node_modules/uuid/dist/esm/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-docker-plugin/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-docker-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-docker-plugin/node_modules/snyk-nodejs-lockfile-parser/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-docker-plugin/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-docker-plugin/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-docker-plugin/.circleci/build-cli.sh: interpreter directive changed from "#! /bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/snyk-docker-plugin/.circleci/build-go-binary-latest.sh: interpreter directive changed from "#! /bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/snyk-docker-plugin/.circleci/slack-notify-failure.sh: interpreter directive changed from "#! /bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/snyk-docker-plugin/.circleci/slack-notify-success.sh: interpreter directive changed from "#! /bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/snyk-go-plugin/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-go-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-gradle-plugin/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-gradle-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-mvn-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-nodejs-lockfile-parser/node_modules/@snyk/error-catalog-nodejs-public/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-nodejs-lockfile-parser/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-nodejs-lockfile-parser/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-nodejs-lockfile-parser/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-nodejs-plugin/node_modules/@snyk/error-catalog-nodejs-public/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-nodejs-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-nodejs-plugin/node_modules/snyk-nodejs-lockfile-parser/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-nodejs-plugin/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-policy/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-python-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-python-plugin/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-resolve-deps/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/sync-content/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/sync-content/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/sync-content/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/sync-content/dist/mjs/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tar/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/ts-jest/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/ts-jest/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/ts-loader/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tshy/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tshy/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tshy/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tshy/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tshy/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tshy/dist/esm/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/webpack-license-plugin/node_modules/needle/bin/needle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@isaacs/ts-node-temp-fork-for-pr-2009/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@isaacs/ts-node-temp-fork-for-pr-2009/dist/bin-cwd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@isaacs/ts-node-temp-fork-for-pr-2009/dist/bin-esm.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@isaacs/ts-node-temp-fork-for-pr-2009/dist/bin-script.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@isaacs/ts-node-temp-fork-for-pr-2009/dist/bin-transpile.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@isaacs/ts-node-temp-fork-for-pr-2009/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@npmcli/package-json/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@npmcli/package-json/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@npmcli/promise-spawn/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@npmcli/run-script/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@npmcli/run-script/lib/node-gyp-bin/node-gyp: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/@npmcli/fs/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@npmcli/git/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@npmcli/git/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@npmcli/installed-package-contents/bin/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@typescript-eslint/typescript-estree/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@typescript-eslint/eslint-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@yarnpkg/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@yarnpkg/core/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@yarnpkg/shell/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/@yarnpkg/shell/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/JSONStream/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/bottleneck/scripts/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/bottleneck/scripts/test_all.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/conventional-changelog-cli/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/conventional-commits-parser/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/cpu-features/deps/cpu_features/cmake/ci/doc/generate_image.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/cpu-features/deps/cpu_features/scripts/make_release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/cpu-features/deps/cpu_features/scripts/run_integration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/cpu-features/deps/cpu_features/scripts/test_integration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/envinfo/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/exit/test/fixtures/create-files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/git-raw-commits/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/gunzip-maybe/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/handlebars/bin/handlebars: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/import-local/fixtures/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/jest/bin/jest.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/lookpath/bin/lookpath.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/marked/bin/marked.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/node-cleanup/tests/bin/grandchild.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/node-cleanup/tests/bin/groupable.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/node-cleanup/tests/bin/stackable.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/npm-run-all/bin/npm-run-all/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/npm-run-all/bin/run-p/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/npm-run-all/bin/run-s/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/opener/bin/opener-bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/pacote/lib/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/parse-github-url/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/peggy/bin/peggy: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/pidtree/bin/pidtree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/prebuild-install/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/prettyjson/bin/prettyjson: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-php-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/snyk-tree/lib/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tap-parser/bin/cmd.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tap/dist/esm/run.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tap-yaml/node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/treeify/examples/fs_tree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/webpack/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/webpack/bin/webpack.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/cross-spawn/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/flat-cache/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/jest-junit/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/jsonwebtoken/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/loader-utils/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/needle/bin/needle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/node-abi/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/npm-install-checks/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/npm-pick-manifest/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/shescape/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/terser/bin/terser.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/ts-node/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/ts-node/dist/bin-script-deprecated.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
node_modules/webpack-cli/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing npmBuildHook

> snyk@1.1295.2 build:prod
> patch-package && npm run build --workspaces && npm run build-cli:prod

patch-package 6.5.0
Applying patches...
global-agent@2.2.0 ✔

> @snyk/cli-alert@1.0.0 build
> tsc


> @snyk/iac-cli-alert@1.0.0 build
> tsc


> @snyk/fix@1.0.0-monorepo build
> tsc


> @snyk/protect@1.0.0-monorepo build
> tsc


> snyk@1.1295.2 build-cli:prod
> node --max-old-space-size=8192 node_modules/webpack/bin/webpack.js --config webpack.prod.ts

(node:2094) [DEP_WEBPACK_COMPILATION_OPTIMIZE_CHUNK_ASSETS] DeprecationWarning: optimizeChunkAssets is deprecated (use Compilation.hooks.processAssets instead and use one of Compilation.PROCESS_ASSETS_STAGE_* as stage option)
(Use `node --trace-deprecation ...` to show where the warning was created)
assets by path ../ 1.47 MiB
  assets by path ../lib/ 361 KiB 255 assets
  assets by path ../../pysrc/ 1.06 MiB 63 assets
  assets by path ../elixirsrc/ 41.2 KiB 22 assets
  assets by path ../scala/*.scala 9.31 KiB 2 assets
  asset ../gosrc/resolve-deps.go 13.7 KiB [emitted] [from: node_modules/snyk-go-plugin/gosrc/resolve-deps.go] [copied]
assets by path commands/ 44 KiB 77 assets
assets by path *.js 20 MiB
  assets by chunk 13.3 MiB (id hint: vendors) 10 assets
assets by path *.ts 1.25 KiB 7 assets
assets by path *.node 148 KiB
  asset 745430ff1652c1ef4784d1a0381e3a3f.node 85.3 KiB [emitted] (auxiliary id hint: vendors)
  asset 32bc01d56c0bafa9494a43f7d3f48d06.node 62.7 KiB [emitted] (auxiliary id hint: vendors)
asset thirdPartyNotice.json 646 KiB [emitted]
asset sql-wasm.wasm 599 KiB [emitted] [from: node_modules/sql.js/dist/sql-wasm.wasm] [copied]
orphan modules 370 KiB [orphan] 141 modules
runtime modules 2.8 KiB 10 modules
modules by path ./node_modules/ 14.3 MiB
  javascript modules 14.2 MiB 2508 modules
  json modules 121 KiB 11 modules
modules by path ./src/ 5.07 MiB
  modules by path ./src/lib/ 767 KiB 233 modules
  modules by path ./src/cli/ 4.32 MiB 84 modules
modules by path ./packages/snyk-fix/ 126 KiB
  modules by path ./packages/snyk-fix/dist/ 84 KiB 49 modules
  modules by path ./packages/snyk-fix/node_modules/ 42.5 KiB
    modules by path ./packages/snyk-fix/node_modules/chalk/source/*.js 10.2 KiB 3 modules
    modules by path ./packages/snyk-fix/node_modules/color-convert/*.js 20.5 KiB 3 modules
31 modules

WARNING in ./node_modules/@yarnpkg/core/lib/miscUtils.js 200:15-28
Critical dependency: the request of a dependency is an expression
 @ ./node_modules/@yarnpkg/core/lib/index.js 15:39-61
 @ ./node_modules/snyk-nodejs-lockfile-parser/dist/parsers/yarn2-lock-parser.js 5:17-41
 @ ./node_modules/snyk-nodejs-lockfile-parser/dist/index.js 13:28-66
 @ ./src/lib/plugins/nodejs-plugin/yarn-workspaces-parser.ts 10:23-61
 @ ./src/lib/plugins/get-deps-from-plugin.ts 17:33-82
 @ ./src/cli/commands/monitor/index.ts 22:31-83
 @ ./src/cli/commands/index.js 17:41-60
 @ ./src/cli/args.ts 87:16-37
 @ ./src/cli/main.ts 8:15-32
 @ ./src/cli/index.ts 13:56-73

WARNING in ./node_modules/@yarnpkg/core/lib/nodeUtils.js 9:10-17
Critical dependency: require function is used in a way in which dependencies cannot be statically extracted
 @ ./node_modules/@yarnpkg/core/lib/Configuration.js 26:39-61
 @ ./node_modules/@yarnpkg/core/lib/index.js 29:22-48 32:22-48
 @ ./node_modules/snyk-nodejs-lockfile-parser/dist/parsers/yarn2-lock-parser.js 5:17-41
 @ ./node_modules/snyk-nodejs-lockfile-parser/dist/index.js 13:28-66
 @ ./src/lib/plugins/nodejs-plugin/yarn-workspaces-parser.ts 10:23-61
 @ ./src/lib/plugins/get-deps-from-plugin.ts 17:33-82
 @ ./src/cli/commands/monitor/index.ts 22:31-83
 @ ./src/cli/commands/index.js 17:41-60
 @ ./src/cli/args.ts 87:16-37
 @ ./src/cli/main.ts 8:15-32
 @ ./src/cli/index.ts 13:56-73

WARNING in ./node_modules/keyv/src/index.js 18:14-40
Critical dependency: the request of a dependency is an expression
 @ ./node_modules/cacheable-request/src/index.js 11:13-28
 @ ./node_modules/got/dist/source/core/index.js 13:25-53
 @ ./node_modules/got/dist/source/create.js 17:15-32
 @ ./node_modules/got/dist/source/index.js 14:17-36 131:13-32
 @ ./node_modules/@yarnpkg/core/lib/httpUtils.js 107:85-99
 @ ./node_modules/@yarnpkg/core/lib/index.js 13:39-61
 @ ./node_modules/snyk-nodejs-lockfile-parser/dist/parsers/yarn2-lock-parser.js 5:17-41
 @ ./node_modules/snyk-nodejs-lockfile-parser/dist/index.js 13:28-66
 @ ./src/lib/plugins/nodejs-plugin/yarn-workspaces-parser.ts 10:23-61
 @ ./src/lib/plugins/get-deps-from-plugin.ts 17:33-82
 @ ./src/cli/commands/monitor/index.ts 22:31-83
 @ ./src/cli/commands/index.js 17:41-60
 @ ./src/cli/args.ts 87:16-37
 @ ./src/cli/main.ts 8:15-32
 @ ./src/cli/index.ts 13:56-73

WARNING in ./node_modules/vscode-languageserver-textdocument/lib/umd/main.js 12:24-31
Critical dependency: require function is used in a way in which dependencies cannot be statically extracted
 @ ./node_modules/dockerfile-ast/lib/parser.js 8:45-90
 @ ./node_modules/dockerfile-ast/lib/main.js 10:17-36
 @ ./node_modules/snyk-docker-plugin/dist/dockerfile/index.js 4:25-50
 @ ./node_modules/snyk-docker-plugin/dist/index.js 6:19-42 8:21-44
 @ ./src/lib/formatters/test/format-test-results.ts 19:15-49
 @ ./src/cli/commands/test/index.ts 17:30-89
 @ ./src/cli/commands/index.js 21:38-54
 @ ./src/cli/args.ts 87:16-37
 @ ./src/cli/main.ts 8:15-32
 @ ./src/cli/index.ts 13:56-73

WARNING in ./node_modules/vscode-languageserver-types/lib/umd/main.js 3:24-31
Critical dependency: require function is used in a way in which dependencies cannot be statically extracted
 @ ./node_modules/dockerfile-ast/lib/comment.js 4:38-76
 @ ./node_modules/dockerfile-ast/lib/main.js 8:18-38
 @ ./node_modules/snyk-docker-plugin/dist/dockerfile/index.js 4:25-50
 @ ./node_modules/snyk-docker-plugin/dist/index.js 6:19-42 8:21-44
 @ ./src/lib/formatters/test/format-test-results.ts 19:15-49
 @ ./src/cli/commands/test/index.ts 17:30-89
 @ ./src/cli/commands/index.js 21:38-54
 @ ./src/cli/args.ts 87:16-37
 @ ./src/cli/main.ts 8:15-32
 @ ./src/cli/index.ts 13:56-73

WARNING in ./src/cli/commands/test/iac/local-execution/parsers/hcl-to-json-v2/parser.js 6:181-188
Critical dependency: require function is used in a way in which dependencies cannot be statically extracted
 @ ./src/cli/commands/test/iac/local-execution/parsers/hcl-to-json-v2/index.ts 4:25-44
 @ ./src/cli/commands/test/iac/local-execution/file-parser.ts 12:25-60
 @ ./src/cli/commands/test/iac/local-execution/measurable-methods.ts 4:22-46
 @ ./src/cli/commands/test/iac/index.ts 10:29-76
 @ ./src/cli/commands/test/index.ts 27:14-30
 @ ./src/cli/commands/index.js 21:38-54
 @ ./src/cli/args.ts 87:16-37
 @ ./src/cli/main.ts 8:15-32
 @ ./src/cli/index.ts 13:56-73

6 warnings have detailed information that is not shown.
Use 'stats.errorDetails: true' resp. '--stats-error-details' to show it.

webpack 5.54.0 compiled with 6 warnings in 36791 ms
Finished npmBuildHook
buildPhase completed in 59 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing npmInstallHook
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: 'snyk@1.1295.2',
npm warn EBADENGINE   required: { node: '^18' },
npm warn EBADENGINE   current: { node: 'v20.18.2', npm: '10.8.2' }
npm warn EBADENGINE }
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: 'shescape@1.6.1',
npm warn EBADENGINE   required: { node: '^10.13.0 || ^12 || ^14 || ^16 || ^18' },
npm warn EBADENGINE   current: { node: 'v20.18.2', npm: '10.8.2' }
npm warn EBADENGINE }
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: 'snyk-mvn-plugin@3.6.1',
npm warn EBADENGINE   required: { node: '^18' },
npm warn EBADENGINE   current: { node: 'v20.18.2', npm: '10.8.2' }
npm warn EBADENGINE }
npm warn EBADENGINE Unsupported engine {
npm warn EBADENGINE   package: 'snyk-nodejs-plugin@1.3.4',
npm warn EBADENGINE   required: { node: '^18' },
npm warn EBADENGINE   current: { node: 'v20.18.2', npm: '10.8.2' }
npm warn EBADENGINE }

up to date in 2s
Finished npmInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/dist/cli/32bc01d56c0bafa9494a43f7d3f48d06.node
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/dist/cli/745430ff1652c1ef4784d1a0381e3a3f.node
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/bare-os/prebuilds/linux-arm64/bare-os.bare
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/bare-os/prebuilds/linux-x64/bare-os.bare
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/bare-fs/prebuilds/linux-arm64/bare-fs.bare
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/bare-fs/prebuilds/linux-x64/bare-fs.bare
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/impl_aarch64_linux_or_android.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/impl_arm_linux_or_android.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/impl_mips_linux_or_android.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/impl_ppc_linux.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_freebsd.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_linux_or_android.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_macos.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_windows.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/filesystem.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/stack_line_reader.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpu_features/deps/cpu_features/src/string_view.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpufeatures/src/binding.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/obj.target/cpufeatures.node
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/cpu-features/build/Release/cpufeatures.node
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/ssh2/lib/protocol/crypto/build/Release/obj.target/sshcrypto/src/binding.o
patchelf: wrong ELF type
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/ssh2/lib/protocol/crypto/build/Release/obj.target/sshcrypto.node
shrinking /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/ssh2/lib/protocol/crypto/build/Release/sshcrypto.node
checking for references to /build/ in /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2...
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patching script interpreter paths in /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2
/nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/bin/snyk: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q86arrg7wqsw0sqx54dwcpnp6c7f170c-nodejs-20.18.2/bin/node"
ERROR: noBrokenSymlinks: the symlink /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/@snyk/cli-alert points to a missing target /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/packages/cli-alert
ERROR: noBrokenSymlinks: the symlink /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/@snyk/iac-cli-alert points to a missing target /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/packages/iac-cli-alert
ERROR: noBrokenSymlinks: the symlink /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/@snyk/protect points to a missing target /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/packages/snyk-protect
ERROR: noBrokenSymlinks: the symlink /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/@snyk/fix points to a missing target /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/packages/snyk-fix
ERROR: noBrokenSymlinks: the symlink /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/.bin/snyk-protect points to a missing target /nix/store/jraq9ka5my7a5cqiqpgw0k3k64kh6560-snyk-1.1295.2/lib/node_modules/snyk/node_modules/@snyk/protect/bin/snyk-protect
ERROR: noBrokenSymlinks: found 5 dangling symlinks and 0 reflexive symlinks
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250207.2921374`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fjdqcajpn1kyz76xzwbbrgvfwy6jp86z-source`

### Notify maintainers

@momeemt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380074
