From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tidal-hifi
Date: Wed, 25 Jun 2025 02:25:45 +0000
Message-ID: <419758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419758
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`tidal-hifi` is not building on aarch64-linux.

Try `nix build nixpkgs#tidal-hifi` on an aarch64-linux machine.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/01pkb4p31pcvfy5r3zbcyqhxicrrqxgi-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/r2hl7ignhmz8hbrbll4v0k05mld98cas-tidal-hifi-5.19.0-npm-deps/package-lock.json
Fixing lockfile
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m lodash.get@4.4.2: This package is deprecated. Use the optional chaining (?.) operator instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @npmcli/move-file@2.0.1: This functionality has been moved to @npmcli/fs
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m gulp-header@1.8.12: Removed event-stream from gulp-header
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m rimraf@2.6.3: Rimraf versions prior to v4 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m lodash.isequal@4.5.0: This package is deprecated. Use require('node:util').isDeepStrictEqual instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m har-validator@5.1.5: this library is no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @humanwhocodes/config-array@0.13.0: Use @eslint/config-array instead
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m lodash.template@4.5.0: This package is deprecated. Use https://socket.dev/npm/package/eta instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m glob@7.2.3: Glob versions prior to v9 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @humanwhocodes/object-schema@2.0.3: Use @eslint/object-schema instead
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m glob@8.1.0: Glob versions prior to v9 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m glob@8.1.0: Glob versions prior to v9 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m glob@7.1.6: Glob versions prior to v9 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m abstract-socket@2.1.1: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m boolean@3.2.0: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m uuid@3.4.0: Please upgrade  to version 7 or higher.  Older versions may use Math.random() in certain circumstances, which is known to be problematic.  See https://v8.dev/blog/math-random for details.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m request@2.88.2: request has been deprecated, see https://github.com/request/request/issues/3142
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m coffee-script@1.12.7: CoffeeScript on NPM has moved to "coffeescript" (no hyphen)
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m eslint@8.57.1: This version is no longer supported. Please see https://eslint.org/version-support for other options.
 
added 841 packages, and audited 842 packages in 4s
 
150 packages are looking for funding
  run `npm fund` for details
 
found [32m[1m0[22m[39m vulnerabilities
patching script interpreter paths in node_modules
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/stylelint/bin/stylelint.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/touch/bin/nodetouch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/remarkable/bin/remarkable.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/sshpk/bin/sshpk-sign: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/sshpk/bin/sshpk-verify: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/sshpk/bin/sshpk-conv: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/hexy/bin/hexy_cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/ts-node/dist/bin-script-deprecated.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/ts-node/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/ts-node/dist/bin-transpile.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/ts-node/dist/bin-esm.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/ts-node/dist/bin-script.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/ts-node/dist/bin-cwd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/temp/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/temp/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@parcel/watcher/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@parcel/watcher/node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/config-file-ts/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/uuid/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/performance-now/test/scripts/initial-value.coffee: interpreter directive changed from "#!/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
node_modules/performance-now/test/scripts/difference.coffee: interpreter directive changed from "#!/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
node_modules/performance-now/test/scripts/delayed-require.coffee: interpreter directive changed from "#!/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
node_modules/performance-now/test/scripts/delayed-call.coffee: interpreter directive changed from "#!/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/tiny-async-pool/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/postject/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/markdown-toc/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/gray-matter/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/swagger-jsdoc/bin/swagger-jsdoc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/node-cleanup/tests/bin/groupable.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/node-cleanup/tests/bin/stackable.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/node-cleanup/tests/bin/grandchild.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/nodemon/bin/nodemon.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/coffee-script/bin/cake: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/coffee-script/bin/coffee: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/tsc-watch/dist/lib/tsc-watch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/ps-tree/bin/ps-tree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/global-prefix/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/electron/vmp-resign.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@electron/windows-sign/bin/electron-windows-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@electron/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/sh"
node_modules/@electron/node-gyp/gyp/gyp_main.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/input_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/easy_xml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/generator/msvs_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/__init__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/mac_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/flock_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/common_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/win_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/gyp/test_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/bin/python3"
node_modules/@electron/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@electron/fuses/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/@electron/get/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/z-schema/bin/z-schema: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/read-binary-file-arch/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
node_modules/copyfiles/copyfiles: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cwb781xbp70f72njqh8vhvbsf1xq87i5-nodejs-22.14.0/bin/node"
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
 
> tidal-hifi@5.19.0 compile
> tsc && npm run sass-and-copy
 
 
> tidal-hifi@5.19.0 sass-and-copy
> npm run sass && npm run copy-files && npm run copy-themes-dev
 
 
> tidal-hifi@5.19.0 sass
> sass ./src/pages/settings/settings.scss ./src/pages/settings/settings.css && sass --no-source-map src/themes:themes
 
 
> tidal-hifi@5.19.0 copy-files
> copyfiles -u 1 --exclude './src/**/*.ts' --exclude './src/**/*.scss' "./src/**/*" ts-dist
 
 
> tidal-hifi@5.19.0 copy-themes-dev
> copyfiles -u 1 "./themes/*" node_modules/electron/dist/resources
 
  [34m•[39m electron-builder  [34mversion[39m=26.0.12 [34mos[39m=6.14.8-asahi
  [34m•[39m loaded configuration  [34mfile[39m=/build/source/build/electron-builder.base.yml
  [34m•[39m writing effective config  [34mfile[39m=dist/builder-effective-config.yaml
  [34m•[39m executing @electron/rebuild  [34melectronVersion[39m=35.1.1 [34march[39m=arm64 [34mbuildFromSource[39m=false [34mappDir[39m=./
  [34m•[39m installing native dependencies  [34march[39m=arm64
  [34m•[39m preparing       [34mmoduleName[39m=@parcel/watcher [34march[39m=arm64
  [34m•[39m finished        [34mmoduleName[39m=@parcel/watcher [34march[39m=arm64
  [34m•[39m preparing       [34mmoduleName[39m=abstract-socket [34march[39m=arm64
  [34m•[39m finished        [34mmoduleName[39m=abstract-socket [34march[39m=arm64
  [34m•[39m completed installing native dependencies
  [34m•[39m packaging       [34mplatform[39m=linux [34march[39m=arm64 [34melectron[39m=35.1.1 [34mappOutDir[39m=dist/linux-arm64-unpacked
  [34m•[39m custom electronDist provided but no zip found; assuming unpacked electron directory.  [34melectronDist[39m=/nix/store/pi9miwxsy4g0izjvcl21fhsjg23kyj1i-castlabs-electron-35.1.1 [34mexpectedFile[39m=electron-v35.1.1+wvcus-linux-arm64.zip
  [34m•[39m copying Electron  [34msource[39m=/nix/store/pi9miwxsy4g0izjvcl21fhsjg23kyj1i-castlabs-electron-35.1.1 [34mdestination[39m=/build/source/dist/linux-arm64-unpacked
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
mv: cannot stat 'dist/linux-unpacked': No such file or directory
```

### Additional context

Only fails on aarch64-linux. Fails on both unstable and 25.05.

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`

### Notify maintainers

@Gerg-L @qbit @spikespaz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419758
