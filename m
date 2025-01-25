From: "Sporesirius" <Sporesirius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shadps4: Emulator crashes when trying to boot Bloodborne
Date: Sat, 25 Jan 2025 22:21:30 +0000
Message-ID: <376814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376814
X-GitHub-Login: Sporesirius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hello,
Using the shadps4 package in nixpkgs, the emulator crashes when trying to start Bloodborne.
I think the problem was something with the trophy key, but I got an answer on https://github.com/shadps4-emu/shadPS4/issues/2088#issuecomment-2614115290 that this has already been fixed, so maybe the problem is something else.

### Steps to reproduce

- Install shadps4 emulator
- Install the game PKG extracted from a PS4
- Boot the game in shadps4
- Emulator closes

### Expected behaviour

Boot the game to the main menu

### Screenshots

_No response_

### Relevant log output
```console
[Loader] <Info> emulator.cpp:Emulator:57: Starting shadps4 emulator v0.5.1 WIP 
[Loader] <Info> emulator.cpp:Emulator:58: Revision GITDIR-NOTFOUND
[Loader] <Info> emulator.cpp:Emulator:59: Branch GIT-NOTFOUND
[Loader] <Info> emulator.cpp:Emulator:60: Description GIT-NOTFOUND
[Config] <Info> emulator.cpp:Emulator:62: General Logtype: async
[Config] <Info> emulator.cpp:Emulator:63: General isNeo: false
[Config] <Info> emulator.cpp:Emulator:64: GPU isNullGpu: false
[Config] <Info> emulator.cpp:Emulator:65: GPU shouldDumpShaders: false
[Config] <Info> emulator.cpp:Emulator:66: GPU vblankDivider: 1
[Config] <Info> emulator.cpp:Emulator:67: Vulkan gpuId: -1
[Config] <Info> emulator.cpp:Emulator:68: Vulkan vkValidation: false
[Config] <Info> emulator.cpp:Emulator:69: Vulkan vkValidationSync: false
[Config] <Info> emulator.cpp:Emulator:70: Vulkan vkValidationGpu: false
[Config] <Info> emulator.cpp:Emulator:71: Vulkan rdocEnable: false
[Config] <Info> emulator.cpp:Emulator:72: Vulkan rdocMarkersEnable: false
[Config] <Info> emulator.cpp:Emulator:73: Vulkan crashDiagnostics: false
[Kernel.Vmm] <Info> address_space.cpp:Impl:421: System managed virtual memory region: 0x400000 - 0x7ffffbfff
[Kernel.Vmm] <Info> address_space.cpp:Impl:424: System reserved virtual memory region: 0x7ffffc000 - 0xfffffffff
[Kernel.Vmm] <Info> address_space.cpp:Impl:427: User virtual memory region: 0x1000000000 - 0x10fffffffff
[Kernel.Vmm] <Info> memory.cpp:MemoryManager:30: Usable memory address space: 1087_GB
[Common.Filesystem] <Critical> trp.cpp:Extract:53: Trophy decryption key is not specified
[Loader] <Error> emulator.cpp:Run:142: Couldn't extract trophies
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/etc/nix/path/nixpkgs

### Notify maintainers

@ryand56
@liberodark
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376814
