From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: webpack-cli
Date: Fri, 28 Feb 2025 17:18:00 +0000
Message-ID: <385848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385848
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Doing `nix build .#webpack-cli` inside the nixpkgs repo

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290723668

### Relevant log output

```console
error: builder for '/nix/store/mfa64841fpb8sdnxxdk98ds1y3pa4zl2-webpack-cli-5.1.4.drv' failed with exit code 1;
       last 25 log lines:
       > yarn pack v1.22.22
       > success Wrote tarball to "/build/tmp.kCyYwOkV4Y/yarn-pack.tgz".
       > Done in 0.12s.
       > Finished yarnInstallHook
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4
       > shrinking /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@nrwl/nx-linux-arm64-gnu/nx.linux-arm64-gnu.node
       > shrinking /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@nrwl/nx-linux-x64-gnu/nx.linux-x64-gnu.node
       > shrinking /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@nrwl/nx-linux-arm-gnueabihf/nx.linux-arm-gnueabihf.node
       > shrinking /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@nrwl/nx-linux-x64-musl/nx.linux-x64-musl.node
       > shrinking /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@nrwl/nx-linux-arm64-musl/nx.linux-arm64-musl.node
       > shrinking /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@parcel/watcher/prebuilds/linux-x64/node.napi.musl.node
       > shrinking /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@parcel/watcher/prebuilds/linux-x64/node.napi.glibc.node
       > checking for references to /build/ in /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4...
       > patching script interpreter paths in /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4
       > stripping (with command strip and flags -S -p) in  /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/bin
       > ERROR: noBrokenSymlinks: the symlink /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@webpack-cli/generators points to a missing target: /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/packages/generators
       > ERROR: noBrokenSymlinks: the symlink /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@webpack-cli/serve points to a missing target: /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/packages/serve
       > ERROR: noBrokenSymlinks: the symlink /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@webpack-cli/configtest points to a missing target: /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/packages/configtest
       > ERROR: noBrokenSymlinks: the symlink /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/@webpack-cli/info points to a missing target: /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/packages/info
       > ERROR: noBrokenSymlinks: the symlink /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/webpack-cli points to a missing target: /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/packages/webpack-cli
       > ERROR: noBrokenSymlinks: the symlink /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/.bin/envinfo points to a missing target: /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/envinfo/dist/cli.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/.bin/webpack points to a missing target: /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack/bin/webpack.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/webpack-cli/node_modules/.bin/import-local-fixture points to a missing target: /nix/store/q3mixnhg1c098xz7rs3hc784jyqqgksz-webpack-cli-5.1.4/lib/node_modules/import-local/fixtures/cli.js
       > ERROR: noBrokenSymlinks: found 8 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/mfa64841fpb8sdnxxdk98ds1y3pa4zl2-webpack-cli-5.1.4.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.79, NixOS, 24.11 (Vicuna), 24.11.20250228.b27ba4e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/q992l7a4qz8a58cq3gzd5ri5k9z84jks-source`

### Notify maintainers

@pyrox0 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385848
