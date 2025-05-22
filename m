From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cutter: no app bundle
Date: Thu, 22 May 2025 17:38:59 +0000
Message-ID: <409831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409831
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`cutter` is currently only installed as an executable, even though there is an app bundle version upstream.

### Steps to reproduce

Build `cutter` on Darwin

### Expected behaviour

`cutter` should provide `Applications/Cutter.app`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

(The bug-ness of this bug is debatable, but it's certainly something I'd like to be different.)

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ad1fkqvkbxhap0gpb688bgrad221lgwj-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Mic92 @dtzWill 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409831
