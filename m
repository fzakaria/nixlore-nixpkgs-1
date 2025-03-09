From: "realhackcraft" <realhackcraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian: new package uses APFS, unable to open
Date: Sun, 09 Mar 2025 20:48:22 +0000
Message-ID: <388526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388526
X-GitHub-Login: realhackcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Obsidian now uses APFS dmg for distribution, which the undmg can't handle.

I read somewhere on another nix user's post that 7zz or apple's hdutil worked.

### Steps to reproduce

Install latest version.

### Expected behaviour

Able to open

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/kzk7wp9scpyxc0r6b3mdr77w1v03xvdj-obsidian-1.8.9.drv' failed with exit code 1;
       last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/83ll009y30zh6wrcn2i7351gg9y45wjr-Obsidian-1.8.9.dmg
       > error: only HFS file systems are supported.
       > do not know how to unpack source archive /nix/store/83ll009y30zh6wrcn2i7351gg9y45wjr-Obsidian-1.8.9.dmg
       For full logs, run 'nix log /nix/store/kzk7wp9scpyxc0r6b3mdr77w1v03xvdj-obsidian-1.8.9.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wiwcgq0wn3n1szp6i508kaidwzchxn2l-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@AtilaSaraiva @ConradMearns @zaninime @qbit @kashw2 @w-lfchen 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/388526
