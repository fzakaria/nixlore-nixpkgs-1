From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.ddterm: extension does not load
Date: Sun, 16 Mar 2025 12:22:30 +0000
Message-ID: <390373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390373
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The ddterm extension currently does not load on 24.11.
GNOME's extension manager shows this error (german; but I think it's clear even without translating):

```
GLib.FileError: Datei »/run/current-system/sw/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/com.github.amezin.ddterm.Extension.xml« konnte nicht geöffnet werden: No such file or directory
```

This file does in fact not exist.

### Steps to reproduce

Install ddterm using Nix in the latest 24.11 version from Satuday 2025-03-15. Logout and log back in, check the "extensions" app.

### Expected behaviour

The extension should load.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.20250313.cdd2ef0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/vawkv67jxh8kl4flrqgpcsmn9inqgvjv-source`

### Notify maintainers

@honnip 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390373
