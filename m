From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mathpix-snipping-tool: Qt error
Date: Sat, 07 Jun 2025 09:22:48 +0000
Message-ID: <414692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414692
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.11)

### Describe the bug

`mathpix-snipping-tool` won't launch.

### Steps to reproduce

```
➜  ~ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p mathpix-snipping-tool --pure 

[nix-shell:~]$ mathpix-snipping-tool 
Authorization required, but no authorization protocol specified

qt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

[339402:339402:20250607,111907.160632:ERROR elf_image_reader.cc:116] no preferred header address
[339402:339402:20250607,111907.160673:ERROR process_reader_linux.cc:520] no module mappings 0x7f87d07fc000
[339402:339402:20250607,111907.161218:ERROR elf_dynamic_array_reader.h:61] tag not found
[339402:339402:20250607,111907.161388:ERROR elf_dynamic_array_reader.h:61] tag not found
[339402:339402:20250607,111907.161471:ERROR elf_dynamic_array_reader.h:61] tag not found
[339402:339402:20250607,111907.161601:ERROR elf_dynamic_array_reader.h:61] tag not found
[339402:339403:20250607,111907.179982:ERROR http_transport_socket.cc:164] SSL_connect
[339402:339403:20250607,111907.180003:ERROR http_transport_socket.cc:570] SSLStream Initialize

[nix-shell:~]$ 
```

### Expected behaviour

Launching application.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.84, NixOS, 24.11 (Vicuna), 24.11.716288.d02d88f8de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@vale981 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414692
