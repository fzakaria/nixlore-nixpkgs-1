From: "mslxl" <mslxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: follow
Date: Sat, 15 Mar 2025 04:12:38 +0000
Message-ID: <390009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390009
X-GitHub-Login: mslxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```bash
nix build nixpkgs#follow
```
### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/mgscd91qmpmzlwjbbg1v0hc2a6fh8hl4-source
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
/build /build/source
/build/source
Installing dependencies
Scope: all 12 workspace projects
Lockfile is up to date, resolution step is skipped

<Output of vite is too long, some build logs are omited here>

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.[39m
[32m✓ built in 21.68s[39m
[?25l[36m?[39m [1mThe modules directories will be removed and reinstalled from scratch. Proceed?[22m [2m(Y/n)[22m [2m‣[22m [36mtrue[39m[4D[?25hbuildPhase completed in 32 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/@sentry/cli-linux-x64/bin/sentry-cli
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/lightningcss-linux-x64-musl/lightningcss.linux-x64-musl.node
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/esbuild-linux-64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/turbo-linux-64/bin/turbo
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/utf-8-validate/prebuilds/linux-x64/utf-8-validate.musl.node
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/utf-8-validate/prebuilds/linux-x64/utf-8-validate.node
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/7zip-bin/linux/arm64/7za
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/7zip-bin/linux/arm/7za
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/7zip-bin/linux/ia32/7za
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/7zip-bin/linux/x64/7za
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/app-builder-bin/linux/arm64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/app-builder-bin/linux/arm/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/app-builder-bin/linux/ia32/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/app-builder-bin/linux/x64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/tsup/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/esbuild/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/bundle-require/node_modules/@esbuild/linux-x64/bin/esbuild
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/builder-util/node_modules/app-builder-bin/linux/riscv64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/builder-util/node_modules/app-builder-bin/linux/arm64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/builder-util/node_modules/app-builder-bin/linux/arm/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/builder-util/node_modules/app-builder-bin/linux/ia32/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/builder-util/node_modules/app-builder-bin/linux/x64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/builder-util/node_modules/app-builder-bin/linux/loong64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/@rollup/rollup-linux-x64-gnu/rollup.linux-x64-gnu.node
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/@rollup/rollup-linux-x64-musl/rollup.linux-x64-musl.node
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/@resvg/resvg-js-linux-x64-gnu/resvgjs.linux-x64-gnu.node
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/@resvg/resvg-js-linux-x64-musl/resvgjs.linux-x64-musl.node
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/lightningcss-linux-x64-gnu/lightningcss.linux-x64-gnu.node
shrinking /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/node_modules/bufferutil/prebuilds/linux-x64/node.napi.node
checking for references to /build/ in /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2
stripping (with command strip and flags -S -p) in  /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/apps/server/.env points to a missing target: /nix/store/8skfkrm3qhb6b622lbl61nizl7vdjbw4-follow-0.2.0-beta.2/share/follow/.env
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source`

### Notify maintainers

@iosmanthus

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390009
