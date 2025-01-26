From: "cmyk" <cmyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: agetty not available in util-linux on Mac
Date: Sun, 26 Jan 2025 21:22:57 +0000
Message-ID: <377125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377125
X-GitHub-Login: cmyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

agetty is not available

```
cmyk@pmbp test ~ % nix-shell -p util-linux
[nix-shell:~/Documents/GitHub/test]$ agetty
bash: agetty: command not found
```

### Steps to reproduce

`nix-shell -p util-linux`
See if agetty is available

### Expected behaviour

agetty should be available

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/d839393vmmlxdgwibr44j2nnp9wnz4k0-initramfs.drv' failed with exit code 1;
       last 6 log lines:
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > no configure script, doing nothing
       > building
       > cp: cannot stat '/nix/store/14jy95m0akr1wqina0qdcrnr8psx1059-util-linux-2.39.2-bin/bin/agetty': No such file or directory
       For full logs, run 'nix-store -l /nix/store/d839393vmmlxdgwibr44j2nnp9wnz4k0-initramfs.drv'.
error: 1 dependencies of derivation '/nix/store/lvzj0kqxq7flq2b6yf253nmj77r1af1y-disk-image.drv' failed to build
cmyk@pmbp test ~ % nix-shell -p util-linux
```

### Additional context

_No response_

### System metadata

these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/hi8pird1pj8d90bjpk2nihvqyjwv5lp0-DarwinTools-1
  /nix/store/39qw3viiz7kni1kz66b20sc3hvrzad04-nix-info
copying path '/nix/store/hi8pird1pj8d90bjpk2nihvqyjwv5lp0-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/39qw3viiz7kni1kz66b20sc3hvrzad04-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/377125
