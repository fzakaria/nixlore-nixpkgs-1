From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS ISO: attribute python missing
Date: Sun, 22 Jun 2025 00:16:57 +0000
Message-ID: <418878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418878
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Sorry if it shouldn't be reported here, I'm confused as to where to report this
After updating my flake.lock today, without updating it for a week, my ISO fails to build for some reason with this error
```
       error: attribute 'python' missing
       at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/os-specific/linux/systemd/default.nix:368:8:
          367|       bash
          368|       (buildPackages.python3Packages.python.withPackages (
             |        ^
          369|         ps:
```
If I only change flake.lock to previous one, it builds succesfully
And this only happens with ISO, which imports my main config, but my main config builds fine, so maybe there's some issue in iso module? Or with some of my slight changes to it (you can check it on my dotfiles repo, in machines/iso/configuration.nix, all modifications are here)

### Steps to reproduce

.

### Expected behaviour

it should build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418878
