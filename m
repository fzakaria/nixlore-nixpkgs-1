From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: program.chromium.enable doesn't install chromium despite standard expectation
Date: Fri, 16 May 2025 11:21:42 +0000
Message-ID: <407595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407595
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

for other packages, e.g. firefox, program.*.enable causes the package to be installed. 

### Steps to reproduce

start with a bare configuration without chromium installed. Add the line

    program.chromium.enabled = true;

to configuration.nix and switch into new configuration try running 

    chromium-browser



### Expected behaviour

chromium-browser shoulid be installed and should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/zf280lsqj4562abhccwhwdpaswwhi9js-stdenv-linux
copying path '/nix/store/zf280lsqj4562abhccwhwdpaswwhi9js-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05pre799423.adaa24fbf467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/3g6wk26mlpsxqmin7fng91nnlkq6nsy1-nixos/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/407595
