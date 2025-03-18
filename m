From: "amyipdev" <amyipdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: degit
Date: Tue, 18 Mar 2025 18:11:15 +0000
Message-ID: <391032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391032
X-GitHub-Login: amyipdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Current Nix state: commit 40c3eb4 of https://github.com/amyipdev/nixos-config

Broke upon `sudo nixos-rebuild switch --upgrade`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292466094/nixlog/1

### Relevant log output

```console
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4
checking for references to /build/ in /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4...
patching script interpreter paths in /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4
/nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/degit: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/acorn points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/acorn/bin/acorn
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/eslint-config-prettier points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/eslint-config-prettier/bin/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/esparse points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/esprima/bin/esparse.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/eslint points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/eslint/bin/eslint.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/esvalidate points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/esprima/bin/esvalidate.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/flat points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/flat/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/husky points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/husky/lib/bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/js-yaml points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/js-yaml/bin/js-yaml.js
copying path '/nix/store/66grzjcscq474z70hrwcchgc4ypmx24q-libshout-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/hfwq0y7yrklqlbww1ac4n5844pvlgy58-sudo-1.9.16p2' from 'https://cache.nixos.org'...
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/he points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/he/bin/he
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/json5 points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/json5/lib/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/lint-staged points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/lint-staged/bin/lint-staged.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/mocha points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/mocha/bin/mocha
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/mkdirp points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/mkdirp/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/_mocha points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/mocha/bin/_mocha
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/nanoid points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/nanoid/bin/nanoid.cjs
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/prettier points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/prettier/bin-prettier.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/rimraf points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/rimraf/bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/node-which points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/which/bin/node-which
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/semver points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/semver/bin/semver.js
ERROR: noBrokenSymlinks: the symlink /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/.bin/rollup points to a missing target: /nix/store/nw05czkf6kq2cppfg09k3zmv3px5vvzz-degit-2.8.4/lib/node_modules/degit/node_modules/rollup/dist/bin/rollup
ERROR: noBrokenSymlinks: found 20 dangling symlinks and 0 reflexive symlinks
error: builder for '/nix/store/1svnxbkyk42za9pgdjp2nnnwkdsaqaaw-degit-2.8.4.drv' failed with exit code 1
copying path '/nix/store/zc55gym7wxlg44ppqqf3b5pcfydb8ypp-sudoers' from 'https://cache.nixos.org'...
copying path '/nix/store/2g3jf3nvng5lakr4arlkrz76rhxp3k90-svox-2018-02-14' from 'https://cache.nixos.org'...
copying path '/nix/store/16w2qqmmm1qbp2773lzx8g5k8hx31zxy-svt-av1-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fv5n14pplqz8393j2pzjpxi5vzbqxj16-syslinux-unstable-2019-02-07' from 'https://cache.nixos.org'...
copying path '/nix/store/wq614f6852xmxxhyl6v9iiyxy819rgd3-sysstat-12.7.4' from 'https://cache.nixos.org'...
copying path '/nix/store/26pqprgq64qygqa12k971p8kfnp31dqf-system-sendmail-1.0' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/lvg19lfykgwrs5a2ml1i4nr22p8cdh99-home-manager-path.drv' failed to build
copying path '/nix/store/pbx3lm27a5lmmhi5zf500iw8az00cdvk-systemd-default-tmpfiles' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/kl9h5npgv7141hbz08ii6ch9jf0g6zdm-home-manager-generation.drv' failed to build
building '/nix/store/3vry60dkk9gjxw6gh7sdx0jmz9z5hsnd-x86_64-34_r14.zip.drv'...
error: 1 dependencies of derivation '/nix/store/lg1rsi1kx9wdg2idqqks0f5jamvk9bpn-unit-home-manager-amy.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lwlcrdazwh2zz7kck4q1pnd8ws3bghc1-system-units.drv' failed to build
copying path '/nix/store/6q4k0nwgdfs3q7dkqmxhrmg43z5ij2n9-systemd-minimal-257.3' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/1zxn1azb45x91fww4syq9cbvcwz25xkp-etc.drv' failed to build
copying path '/nix/store/8s54w5krjd7dldlfj25il95hjs85rjh0-taglib-2.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/a3zna57g7sq8yjb05w25k77r4qc4i15i-tailscale-1.80.3' from 'https://cache.nixos.org'...
copying path '/nix/store/zn7rzkda9n2q737mmvpv8xvj65wqvqxj-talloc-2.4.3' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/f6nlf93m05xb0x1ar41bavgfphgi2ajf-nixos-system-clairo-25.05beta768633.c80f6a7e10b3.drv' failed to build
```

### Additional context

Haven't `--upgrade`d in a while, but this is a breaking issue. I only use degit rarely, so I'm able to move on with my rebuild for now - but looks like degit has been having build failures of this variety for some time.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05beta723344.d3c42f187194`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/amy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/amy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/amy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/amy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/968payh0qnq6n9fqcc9p872sfqiagmj0-lix-2.91.1/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@kidonng 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391032
