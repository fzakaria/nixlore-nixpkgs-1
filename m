From: "xenon-xe54" <xenon-xe54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapscii: mark as broken
Date: Thu, 03 Jul 2025 01:53:34 +0000
Message-ID: <393712.c3030188992@nixpkgs.nixlore.dev>
In-Reply-To: <393712@nixpkgs.nixlore.dev>
References: <393712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393712#issuecomment-3030188992
X-GitHub-Login: xenon-xe54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
This package still broken.

Below all messages from my system after add mapscii in my config and try rebuild my system

```

building Nix...
building the system configuration...
these 12 derivations will be built:
  /nix/store/6xbd9mm2ycrm7ma7qs9ll0sc1zrr99xd-mapscii-0.3.1.drv
  /nix/store/nx724lplf8s0h7dmpvfc252l0pg84wpy-system-path.drv
  /nix/store/8vz70xwphxp22dbjn2yhcrw9l54scyc0-dbus-1.drv
  /nix/store/96dfgq7jpdj0h4cx3q6b7mssw34v67im-X-Restart-Triggers-dbus.drv
  /nix/store/r8v3a6wh67cr4wx57vniwd8y8p7bxq6m-unit-dbus.service.drv
  /nix/store/zpr5a6dppzqjfwxagbvj6vk0543fv105-X-Restart-Triggers-polkit.drv
  /nix/store/vbphifra3cn70wqlpzqksadr2kwq0xbq-unit-polkit.service.drv
  /nix/store/4gx7cwkx4crcarhpmgavsvihq2g7g4f8-system-units.drv
  /nix/store/l32is7q1grjkz92wgb0dz5wah40ngjxa-unit-dbus.service.drv
  /nix/store/da6bg7laylzqsymvhkbij7xr4p32hp88-user-units.drv
  /nix/store/mj14y2c48y8jskfzd401xlk81824sfid-etc.drv
  /nix/store/6wzr1f869khiixvj8rkmylf8lssbxnn5-nixos-system-NixPC-25.05.805252.b43c397f6c21.drv
building '/nix/store/6xbd9mm2ycrm7ma7qs9ll0sc1zrr99xd-mapscii-0.3.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/78idqbgzm7h3q9nbiymqspvdi6iirsh4-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/blkh6hbjyhy41kvnpy7hfj3a0hlgncn4-mapscii-0.3.1-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/blkh6hbjyhy41kvnpy7hfj3a0hlgncn4-mapscii-0.3.1-npm-deps
Installing dependencies
npm warn old lockfile
npm warn old lockfile The package-lock.json file was created with an old version of npm,
npm warn old lockfile so supplemental metadata must be fetched from the registry.
npm warn old lockfile
npm warn old lockfile This is a one-time fix-up, please be patient...
npm warn old lockfile

added 140 packages, and audited 141 packages in 872ms

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/pbf/bin/pbf: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/cross-spawn/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/ajv/scripts/info: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/ajv/scripts/publish-built-version: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/sh"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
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

up to date, audited 23 packages in 324ms

found 0 vulnerabilities
Finished npmInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1
checking for references to /build/ in /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1...
patching script interpreter paths in /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/esparse points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/esprima/bin/esparse.js
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/eslint points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/eslint/bin/eslint.js
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/semver points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/semver/bin/semver.js
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/acorn points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/acorn/bin/acorn
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/which points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/which/bin/which
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/js-yaml points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/js-yaml/bin/js-yaml.js
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/mkdirp points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/mkdirp/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/esvalidate points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/esprima/bin/esvalidate.js
ERROR: noBrokenSymlinks: the symlink /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/.bin/rimraf points to a missing target: /nix/store/1zga05hgl34xklzrp5yjv1rqa421a868-mapscii-0.3.1/lib/node_modules/mapscii/node_modules/rimraf/bin.js
ERROR: noBrokenSymlinks: found 9 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
error: builder for '/nix/store/6xbd9mm2ycrm7ma7qs9ll0sc1zrr99xd-mapscii-0.3.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/nx724lplf8s0h7dmpvfc252l0pg84wpy-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6wzr1f869khiixvj8rkmylf8lssbxnn5-nixos-system-NixPC-25.05.805252.b43c397f6c21.drv' failed to build
```
