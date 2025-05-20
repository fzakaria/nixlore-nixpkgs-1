From: "Jasper-Ben" <Jasper-Ben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: doctoc: noBrokenSymlinks
Date: Tue, 20 May 2025 11:42:30 +0000
Message-ID: <409046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409046
X-GitHub-Login: Jasper-Ben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Doctoc in Nixpkgs 25.05 fails due to broken Symlinks

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/297539726

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/svr202w0a8n7s99ajskv7awbbq59f5s9-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/gp7rsxv62rk9xh4pjh2j6f133m7khmzy-doctoc-2.2.0-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/gp7rsxv62rk9xh4pjh2j6f133m7khmzy-doctoc-2.2.0-npm-deps
Installing dependencies
npm warn old lockfile
npm warn old lockfile The package-lock.json file was created with an old version of npm,
npm warn old lockfile so supplemental metadata must be fetched from the registry.
npm warn old lockfile
npm warn old lockfile This is a one-time fix-up, please be patient...
npm warn old lockfile

added 266 packages, and audited 429 packages in 5s

17 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/uuid/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/traverse/examples/stringify.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap-parser/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap-mocha-reporter/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/bin/run.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/tap-parser/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/tap/node_modules/cardinal/bin/cdl.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/nyc/bin/nyc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
node_modules/opener/bin/opener-bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Executing npmInstallHook
npm warn old lockfile
npm warn old lockfile The package-lock.json file was created with an old version of npm,
npm warn old lockfile so supplemental metadata must be fetched from the registry.
npm warn old lockfile
npm warn old lockfile This is a one-time fix-up, please be patient...
npm warn old lockfile

up to date, audited 72 packages in 1s

found 0 vulnerabilities
Finished npmInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0
checking for references to /build/ in /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0...
patching script interpreter paths in /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0
/nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/doctoc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/jsesc points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/jsesc/bin/jsesc
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/tap-parser points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/tap-parser/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/json5 points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/json5/lib/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/parser points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/@babel/parser/bin/babel-parser.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/tap points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/tap/bin/run.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/esparse points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/esprima/bin/esparse.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/js-yaml points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/js-yaml/bin/js-yaml.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/semver points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/semver/bin/semver.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/opener points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/opener/bin/opener-bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/uuid points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/uuid/bin/uuid
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/nyc points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/nyc/bin/nyc.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/tap-mocha-reporter points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/tap-mocha-reporter/index.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/color-support points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/color-support/bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/browserslist points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/browserslist/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/rimraf points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/rimraf/bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/esvalidate points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/esprima/bin/esvalidate.js
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/node-which points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/which/bin/node-which
ERROR: noBrokenSymlinks: the symlink /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/.bin/mkdirp points to a missing target: /nix/store/3bdakv8xpkfvrz9d0xq15yxy4zijhk2b-doctoc-2.2.0/lib/node_modules/doctoc/node_modules/mkdirp/bin/cmd.js
ERROR: noBrokenSymlinks: found 18 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

### Additional context

This is a known issue with multiple packages, see: https://github.com/NixOS/nixpkgs/issues/391281#issuecomment-2737692300

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11.20250514.5d73626`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/409046
