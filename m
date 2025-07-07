From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrangler: build failed on aarch64 darwin
Date: Mon, 07 Jul 2025 02:48:14 +0000
Message-ID: <423082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423082
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

the package failed to build because of pnpm dependencies checksum

### Steps to reproduce

1. nix-shell -p wrangler

### Expected behaviour

build

### Screenshots

_No response_

### Relevant log output

```console
dependencies:
+ @actions/artifact 2.2.1
+ @changesets/changelog-github 0.5.0
+ @changesets/cli 2.28.0
+ @changesets/parse 0.4.0
+ @cloudflare/workers-types 4.20250617.0
+ @ianvs/prettier-plugin-sort-imports 4.2.1
+ @manypkg/cli 0.23.0
+ @types/node 20.17.32
+ @vue/compiler-sfc 3.3.4
+ cross-env 7.0.3
+ dotenv-cli 7.3.0
+ esbuild 0.25.4
+ esbuild-register 3.5.0
+ jsonc-parser 3.2.0
+ prettier 3.2.5
+ prettier-plugin-packagejson 2.2.18
+ tree-kill 1.2.2
+ turbo 2.2.3
+ typescript 5.7.3
+ vite 5.4.14
+ vitest 3.2.3

Done in 3m 53.1s using pnpm v9.15.9
installPhase completed in 3 minutes 55 seconds
Running phase: fixupPhase
error: hash mismatch in fixed-output derivation '/nix/store/jfz5yk8wr39z3fxa82s5xrfk8ih53hi7-wrangler-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-r3QswmqP6CNufnsFM0KeKojm/HjHogrfYO/TdL3SrmA=
            got:    sha256-/+MdmCSOzeA0HW924bH+27qj4KecIjAte3w8LlVythc=
error: 1 dependencies of derivation '/nix/store/cp2x11zvj3fijahq8yxxp738yhawk7j6-wrangler-4.22.0.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/user/.config/nix/nix.conf:/Users/user/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfns45lw4nm4b4yfrsy8mskw06wyy33b-lix-2.93.2/share`
 - nixpkgs: `/nix/store/gfwa82ddpxsccq89rm4pnm2bk9y4cprp-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423082
