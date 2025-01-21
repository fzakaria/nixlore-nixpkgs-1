From: "wrenix" <wrenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LocalSend: Failed to load dynamic library 'librhttp.so'
Date: Tue, 21 Jan 2025 08:19:16 +0000
Message-ID: <375464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375464
X-GitHub-Login: wrenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

a librhttp.so is missing

### Steps to reproduce

- start localsend
- bug window appear with "Log" content

### Expected behaviour

localsend startup

### Screenshots

_No response_

### Relevant log output

```console
LocalSend 1.16.1 (56)

Error: Invalid argument(s): Failed to load dynamic library 'librhttp.so': librhttp.so: cannot open shared object file: No such file or directory

*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 3285, tid: 139725758731968, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '7d7673e2c809d840350d63b3414afd35'
isolate_dso_base: 7f142343f000, vm_dso_base: 7f142343f000
isolate_instructions: 7f1423929e40, vm_instructions: 7f1423923000
    #00 abs 00007f1423f5a335 virt 0000000000b1b335 _kDartIsolateSnapshotInstructions+0x6304f5
    #01 abs 00007f1423ea2de6 virt 0000000000a63de6 _kDartIsolateSnapshotInstructions+0x578fa6
    #02 abs 00007f1423ea2d85 virt 0000000000a63d85 _kDartIsolateSnapshotInstructions+0x578f45
    #03 abs 00007f1423ea2fd4 virt 0000000000a63fd4 _kDartIsolateSnapshotInstructions+0x579194
    #04 abs 00007f1423ea2d3e virt 0000000000a63d3e _kDartIsolateSnapshotInstructions+0x578efe
    #05 abs 00007f1423fe1299 virt 0000000000ba2299 _kDartIsolateSnapshotInstructions+0x6b7459
    #06 abs 00007f1423fe1226 virt 0000000000ba2226 _kDartIsolateSnapshotInstructions+0x6b73e6
    #07 abs 00007f1423fe0d9f virt 0000000000ba1d9f _kDartIsolateSnapshotInstructions+0x6b6f5f
    #08 abs 00007f1423fe0cfa virt 0000000000ba1cfa _kDartIsolateSnapshotInstructions+0x6b6eba
    #09 abs 00007f1423fe0c7a virt 0000000000ba1c7a _kDartIsolateSnapshotInstructions+0x6b6e3a
    #10 abs 00007f1423fdc1f5 virt 0000000000b9d1f5 _kDartIsolateSnapshotInstructions+0x6b23b5
    #11 abs 00007f1423fd7f4e virt 0000000000b98f4e _kDartIsolateSnapshotInstructions+0x6ae10e
    #12 abs 00007f1423ea340a virt 0000000000a6440a _kDartIsolateSnapshotInstructions+0x5795ca
    #13 abs 00007f142394f774 virt 0000000000510774 _kDartIsolateSnapshotInstructions+0x25934
    #14 abs 00007f1423feecb8 virt 0000000000bafcb8 _kDartIsolateSnapshotInstructions+0x6c4e78
    #15 abs 00007f1423ea37f0 virt 0000000000a647f0 _kDartIsolateSnapshotInstructions+0x5799b0
    #16 abs 00007f1423ff2632 virt 0000000000bb3632 _kDartIsolateSnapshotInstructions+0x6c87f2
    #17 abs 00007f14239426d9 virt 00000000005036d9 _kDartIsolateSnapshotInstructions+0x18899
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 25.05 (Warbler), 25.05beta729683.88195a94f390`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

 -  @sikmir
 -  @linsui
 -  @pandapip1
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
GitHub: https://github.com/NixOS/nixpkgs/issues/375464
