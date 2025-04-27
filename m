From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lixPackageSets.lix_2_92.lix on x86_64-darwin
Date: Sun, 27 Apr 2025 00:32:09 +0000
Message-ID: <402173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402173
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Attempt to build `lixPackageSets.lix_2_92.lix` (eg. `nix build nixpkgs#lixPackageSets.lix_2_92.lix`)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/294490230

### Relevant log output

```console
Log is too long to paste into issue - see https://github.com/canidae-solutions/lix-quick-install-action/actions/runs/14292246760/job/40093716255 for full log
```

### Additional context

First observed in GitHub actions, but can reproduce in an x86_64-darwin virtual machine. Failure only occurs on x86_64-darwin - all other systems build successfully (nixpkgs cache hit). Does not occur when building Lix from upstream overlay.

Upstream bug report: https://git.lix.systems/lix-project/lix/issues/793

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.7.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/ruby/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xzyssjl1jnkblm67naz7xg1llyryp17s-lix-2.92.0/share`
 - nixpkgs: `/nix/store/bhiwv7346m46p0xir6wk8xiz9k5gvj76-source`

### Notify maintainers

@RaitoBezarius @Qyriad @9999years @lf-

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402173
