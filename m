From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: edb: yasm path hardcoded as /usr/bin
Date: Wed, 22 Jan 2025 00:53:44 +0000
Message-ID: <375695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375695
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

edb fails to patch any instruction as it hardcodes the path to yasm as `/usr/bin/yasm`.
There might be other hardcoded program paths in edb, I haven't checked myself.

### Steps to reproduce

1. Open any binary, run to any point.
2. Press space on an instruction
3. Press enter



### Expected behaviour

yasm is called, being able to patch instructions

### Screenshots

_No response_

### Relevant log output

```console
`RUNNING ASM TOOL:  "/usr/bin/yasm" ("-f", "bin", "/tmp/edb_asm_temp_39300_TkRTrk.asm", "-o", "/tmp/edb_asm_temp_39300_rHIExZ.bin")
`
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30-rt30, NixOS, 25.05, 25.05beta735357.bffc22eb1217`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"agenix, apple-silicon-support, home-manager, musnix, nixos, nixos-mailserver"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@lihop @maxxk 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/375695
