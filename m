From: "stephanschindel" <stephanschindel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: filen-desktop: Mount as network drive fails
Date: Sat, 31 May 2025 09:39:31 +0000
Message-ID: <412631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412631
X-GitHub-Login: stephanschindel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Mounting the filen cloud as a virtual drive fails.

Maybe there is a missing dependency? (FUSE?)

### Steps to reproduce

Go to "Mounts"
Go to "Network Drive"
Choose a folder in your home directory
Enable the drive

### Expected behaviour

Filen should mount the drive

### Screenshots

_No response_

### Relevant log output
```console
`Error occurred in handler for 'restartNetworkDrive': Error: Could not start network drive (exit).
    at ChildProcess.<anonymous> (/nix/store/1v9rq5vpksm3a58jjsldclgzna4yc0kg-filen-desktop-3.0.47-extracted/resources/app.asar/node_modules/@filen/network-drive/dist/index.js:728:24)
    at ChildProcess.emit (node:events:518:28)
    at ChildProcess._handle.onexit (node:internal/child_process:293:12)`
```
### Additional context

_No response_

### System metadata

`this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux
copying path '/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/030zwnyrng6gx425qdzmvdi9aqasi27m-nixos-25.05/nixos`
`

### Notify maintainers

@smissingham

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412631
