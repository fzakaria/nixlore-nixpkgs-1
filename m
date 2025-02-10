From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neotest: marked as broken on unstable
Date: Mon, 10 Feb 2025 23:29:07 +0000
Message-ID: <381022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381022
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Package ‘vimplugin-luajit2.1-neotest-5.8.0-1-unstable-5.8.0-1’ in /nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source/pkgs/development/lua-modules/generated-packages.nix:2813 is marked as broken, refusing to evaluate.


### Steps to reproduce

Having neotest as part of your config, in my case through nixvim.

### Expected behaviour

Package builds

### Screenshots

_No response_

### Relevant log output

```console
Package ‘vimplugin-luajit2.1-neotest-5.8.0-1-unstable-5.8.0-1’ in /nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source/pkgs/development/lua-modules/generated-packages.nix:2813 is marked as broken, refusing to evaluate.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: [omitted]
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jz1qwrr907gs507rji43y16ygldpmvsx-lix-2.91.1/share`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`

### Notify maintainers

@mrcjkb 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381022
