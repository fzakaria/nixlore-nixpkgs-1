From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: eslint
Date: Sat, 08 Feb 2025 02:40:29 +0000
Message-ID: <380266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380266
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Try to build `eslint` package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287782917

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/v5p131mhmybq1a74qsmd8vb58325cmwj-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/8j7ggrjn22xyz7vymz9mgh14j2pji3a0-eslint-9.10.0-npm-deps/package-lock.json
\\\Installing dependencies
npm warn deprecated readdir-scoped-modules@1.1.0: This functionality has been moved to @npmcli/fs
npm warn deprecated inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
npm warn deprecated debuglog@1.0.1: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.
npm warn deprecated read-package-json@2.1.2: This package is no longer supported. Please use @npmcli/package-json instead.
npm warn deprecated rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
npm warn deprecated rollup-plugin-inject@3.0.2: This package has been deprecated and is no longer maintained. Please use @rollup/plugin-inject.
npm warn deprecated glob@7.2.3: Glob versions prior to v9 are no longer supported
npm warn deprecated glob@7.2.3: Glob versions prior to v9 are no longer supported
npm warn deprecated glob@7.2.3: Glob versions prior to v9 are no longer supported
npm warn deprecated glob@7.2.3: Glob versions prior to v9 are no longer supported
npm warn deprecated glob@8.1.0: Glob versions prior to v9 are no longer supported
npm warn deprecated glob@7.1.6: Glob versions prior to v9 are no longer supported
npm warn deprecated glob@7.1.7: Glob versions prior to v9 are no longer supported
npm warn deprecated sourcemap-codec@1.4.8: Please use @jridgewell/sourcemap-codec instead
npm warn deprecated read-installed@4.0.3: This package is no longer supported.
npm warn deprecated sinon@11.1.2: 16.1.1

added 1431 packages, and audited 1433 packages in 35s

236 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/@babel/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@babel/helper-compilation-targets/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@babel/helper-create-class-features-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@babel/helper-create-regexp-features-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@babel/preset-env/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@puppeteer/browsers/lib/cjs/main-cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@puppeteer/browsers/lib/esm/main-cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@snyk/github-codeowners/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@stencil/core/bin/stencil: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@stencil/core/dev-server/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/@trunkio/launcher/launcher_test: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/@trunkio/launcher/trunk.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@wdio/mocha-framework/node_modules/mocha/bin/_mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@wdio/mocha-framework/node_modules/mocha/bin/mocha.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@wdio/mocha-framework/node_modules/mocha/lib/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@wdio/cli/bin/wdio.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/c8/bin/c8.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/edgedriver/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/edgedriver/bin/edgedriver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/eslint-plugin-unicorn/node_modules/regjsparser/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/eslint-plugin-unicorn/node_modules/regjsparser/bin/parser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/eslint-plugin-unicorn/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/gray-matter/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/lint-staged/bin/lint-staged.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/load-perf/bin/load-perf.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/mocha/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/mocha/bin/_mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/mocha/bin/mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/mocha/lib/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/node-gyp/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/node-gyp/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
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
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/nypm/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/tsx/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/tsx/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/vite/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/webpack/bin/webpack.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/webpack-cli/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/yorkie/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@istanbuljs/load-nyc-config/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/crc-32/bin/crc32.njs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/envinfo/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/eslump/src/cli-runner.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/fast-xml-parser/src/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/flat/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/geckodriver/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/geckodriver/bin/geckodriver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/giget/dist/cli.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/giget/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/import-local/fixtures/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/install-artifact-from-github/bin/install-from-cache.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/install-artifact-from-github/bin/save-to-github-cache.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/jiti/bin/jiti.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/knip/bin/knip.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/linefix/bin/fix.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/marked/bin/marked.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/nopt/examples/my-program.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/re2/vendor/re2/doc/mksyntaxgo: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/re2/vendor/re2/doc/mksyntaxhtml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/re2/vendor/re2/doc/mksyntaxwiki: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/re2/vendor/re2/benchlog/benchplot.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python"
node_modules/re2/vendor/re2/runtests: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/re2/vendor/re2/app/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/re2/re2/make_unicode_casefold.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/re2/vendor/re2/re2/make_unicode_groups.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/re2/vendor/re2/lib/git/commit-msg.hook: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
node_modules/re2/vendor/re2/.github/bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/re2/.github/cmake.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/absl/copts/generate_copts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/re2/vendor/abseil-cpp/absl/abseil.podspec.gen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/re2/vendor/abseil-cpp/ci/cmake_install_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_arm_clang-latest_libcxx_bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_clang-latest_libcxx_asan_bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_clang-latest_libcxx_bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_clang-latest_libcxx_tsan_bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_clang-latest_libstdcxx_bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_gcc_alpine_cmake.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_gcc-floor_libstdcxx_bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_gcc-latest_libstdcxx_bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/linux_gcc-latest_libstdcxx_cmake.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/macos_xcode_bazel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/ci/macos_xcode_cmake.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/CMake/install_test_project/test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
node_modules/re2/vendor/abseil-cpp/conanfile.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python"
node_modules/re2/vendor/abseil-cpp/create_lts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
node_modules/regexp-tree/bin/regexp-tree: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/sha.js/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/tlds/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/tldts/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/treeify/examples/fs_tree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/untyped/dist/cli.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/untyped/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/babel-plugin-polyfill-corejs2/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/eslint-release/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/eslint-release/bin/eslint-generate-prerelease.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/eslint-release/bin/eslint-generate-release.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/eslint-release/bin/eslint-publish-release.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/make-dir/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/markdown-it/bin/markdown-it.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/miller-rabin/bin/miller-rabin: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/npm-license/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/npm-license/bin/npm-license: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/postcss/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/recast/example/add-braces: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/recast/example/generic-identity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/recast/example/identity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/recast/example/to-while: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/regjsparser/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/regjsparser/bin/parser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/shelljs/bin/shjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/wait-port/bin/wait-port.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/@originjs/vite-plugin-commonjs/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
node_modules/read-installed/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 1 minutes 18 seconds
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Executing npmInstallHook
Finished npmInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/esbuild/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/tsx/node_modules/esbuild/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/tsx/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/esbuild-linux-64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/@rollup/rollup-linux-x64-gnu/rollup.linux-x64-gnu.node
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/@rollup/rollup-linux-x64-musl/rollup.linux-x64-musl.node
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/re2.node
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/addon.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/util.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/new.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/replace.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/split.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/to_string.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/search.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/test.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/exec.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/match.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/lib/accessors.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/synchronization/internal/futex_waiter.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/synchronization/internal/graphcycles.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/synchronization/internal/kernel_timeout.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/synchronization/internal/per_thread_sem.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/synchronization/internal/create_thread_identity.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/synchronization/internal/waiter_base.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/synchronization/mutex.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/str_cat.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/charconv.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/match.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/numbers.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/ascii.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/charconv_bigint.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/charconv_parse.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/str_format/output.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/str_format/bind.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/str_format/parser.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/str_format/arg.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/str_format/float_conversion.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/str_format/extension.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/internal/memutil.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/string_view.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/strings/str_split.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/hash/internal/low_level_hash.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/hash/internal/city.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/hash/internal/hash.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/flags/marshalling.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/flags/reflection.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/flags/commandlineflag.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/flags/usage_config.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/flags/internal/flag.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/flags/internal/private_handle_accessor.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/flags/internal/program_name.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/flags/internal/commandlineflag.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/internal/cctz/src/time_zone_info.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/internal/cctz/src/time_zone_if.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/internal/cctz/src/time_zone_fixed.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/internal/cctz/src/time_zone_lookup.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/internal/cctz/src/zone_info_source.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/internal/cctz/src/time_zone_posix.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/internal/cctz/src/time_zone_impl.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/internal/cctz/src/time_zone_libc.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/time.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/duration.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/time/clock.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/debugging/symbolize.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/debugging/internal/vdso_support.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/debugging/internal/address_is_readable.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/debugging/internal/examine_stack.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/debugging/internal/demangle.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/debugging/internal/elf_mem_image.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/debugging/stacktrace.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/cycleclock.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/low_level_alloc.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/sysinfo.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/spinlock.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/throw_delegate.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/spinlock_wait.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/thread_identity.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/raw_logging.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/unscaledcycleclock.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/base/internal/strerror.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/numeric/int128.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/log/globals.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/log/log_sink.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/log/internal/proto.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/log/internal/globals.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/log/internal/log_sink_set.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/log/internal/log_format.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/log/internal/log_message.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/log/internal/nullguard.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/abseil-cpp/absl/container/internal/raw_hash_set.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/unicode_casefold.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/mimics_pcre.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/re2.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/regexp.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/prog.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/bitmap256.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/tostring.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/dfa.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/prefilter_tree.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/simplify.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/compile.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/perl_groups.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/filtered_re2.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/set.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/nfa.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/parse.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/onepass.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/prefilter.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/bitstate.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/re2/unicode_groups.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/util/rune.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/util/strutil.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2/vendor/re2/util/pcre.o
patchelf: wrong ELF type
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/re2/build/Release/obj.target/re2.node
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-os/prebuilds/android-arm/bare-os.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-os/prebuilds/android-ia32/bare-os.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-os/prebuilds/android-arm64/bare-os.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-os/prebuilds/linux-arm64/bare-os.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-os/prebuilds/linux-x64/bare-os.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-os/prebuilds/android-x64/bare-os.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/vite/node_modules/esbuild/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/vite/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/@swc/core-linux-x64-gnu/swc.linux-x64-gnu.node
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/@swc/core-linux-x64-musl/swc.linux-x64-musl.node
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-fs/prebuilds/android-arm64/bare-fs.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-fs/prebuilds/android-arm/bare-fs.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-fs/prebuilds/android-ia32/bare-fs.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-fs/prebuilds/linux-arm64/bare-fs.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-fs/prebuilds/android-x64/bare-fs.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/bare-fs/prebuilds/linux-x64/bare-fs.bare
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/@originjs/vite-plugin-commonjs/node_modules/esbuild/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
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
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0
/nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
ERROR: noBrokenSymlinks: the symlink /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/node_modules/eslint-config-eslint points to a missing target /nix/store/9xjd09g4jfixd3zhyv2nxx85nq2s25i8-eslint-9.10.0/lib/node_modules/eslint/packages/eslint-config-eslint
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

There seem to be several recent issues with `noBrokenSymlinks` errors, so there may be some general problem:
https://github.com/NixOS/nixpkgs/issues/380176#issuecomment-2644169884

### System metadata

Logs are taken from Hydra.

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380266
