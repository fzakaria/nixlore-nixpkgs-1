From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: typespec (noBrokenSymlinks)
Date: Sat, 08 Mar 2025 09:58:59 +0000
Message-ID: <388160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388160
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. `nix build nixpkgs#typespec`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290562211

### Relevant log output

```console
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/compiler/node_modules/@typespec/internal-build-utils points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/internal-build-utils
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/compiler/node_modules/tmlanguage-generator points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/tmlanguage-generator
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/typespec-vs points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/typespec-vs
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/tmlanguage-generator points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/tmlanguage-generator
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/typespec-vscode points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/typespec-vscode
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/http-specs points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/http-specs
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/react-components points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/react-components
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/xml points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/xml
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/best-practices points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/best-practices
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/html-program-viewer points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/html-program-viewer
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/sse points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/sse
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/http-server-csharp points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/http-server-csharp
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/events points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/events
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/playground-website points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/playground-website
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/versioning points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/versioning
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/bundler points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/bundler
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/playground points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/playground
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/bundle-uploader points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/bundle-uploader
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/website points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/website
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/tspd points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/tspd
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/spector points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/spector
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/streams points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/streams
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/spec-dashboard points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/spec-dashboard
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/library-linter points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/library-linter
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/openapi3 points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/openapi3
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/spec-api points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/spec-api
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/e2e points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/e2e
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/openapi points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/openapi
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/http points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/http
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/http-server-javascript points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/http-server-javascript
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/monarch points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/monarch
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/samples points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/samples
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/internal-build-utils points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/internal-build-utils
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/spec-coverage-sdk points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/spec-coverage-sdk
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/protobuf points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/protobuf
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/rest points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/rest
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/spec points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/spec
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/astro-utils points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/astro-utils
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/.pnpm/node_modules/@typespec/json-schema points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/json-schema
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/@typespec/eslint-plugin points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/eslint-plugin-typespec
ERROR: noBrokenSymlinks: the symlink /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/node_modules/@typespec/prettier-plugin-typespec points to a missing target: /nix/store/d4gq32gzyxy0v9p79lk3vshbrkcj1aaq-typespec-0.64.0/lib/typespec/packages/prettier-plugin-typespec
ERROR: noBrokenSymlinks: found 41 dangling symlinks and 0 reflexive symlinks
```

### Additional context

I noticed this failure when trying to build packages that depend on `pnpm_9`, I'm not a user of this package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4-zen1, NixOS, 25.05 (Warbler), 25.05.20250301.303bd80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - nixpkgs: `/nix/store/7g9h6nlrx5h1lwqy4ghxvbhb7imm3vcb-source`


### Notify maintainers

@PauKaifler 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/388160
