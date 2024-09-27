From: "henkery" <henkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Fri, 27 Sep 2024 18:19:24 +0000
Message-ID: <340215.c2379824064@nixpkgs.nixlore.dev>
In-Reply-To: <340215@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#issuecomment-2379824064
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you send the logs here? I'm still waiting on SDL3 to be added

The logs don't say very much as it's a segfault
```[nix-shell:~/projects/shad]$ shadps4 
[Loader] <Info> emulator.cpp:Emulator:56: Starting shadps4 emulator v0.3.0 
[Loader] <Info> emulator.cpp:Emulator:57: Revision GITDIR-NOTFOUND
[Loader] <Info> emulator.cpp:Emulator:58: Branch GIT-NOTFOUND
[Loader] <Info> emulator.cpp:Emulator:59: Description GIT-NOTFOUND
[Config] <Info> emulator.cpp:Emulator:61: General isNeo: false
[Config] <Info> emulator.cpp:Emulator:62: GPU isNullGpu: false
[Config] <Info> emulator.cpp:Emulator:63: GPU shouldDumpShaders: false
[Config] <Info> emulator.cpp:Emulator:64: GPU shouldDumpPM4: false
[Config] <Info> emulator.cpp:Emulator:65: GPU vblankDivider: 1
[Config] <Info> emulator.cpp:Emulator:66: Vulkan gpuId: -1
[Config] <Info> emulator.cpp:Emulator:67: Vulkan vkValidation: false
[Config] <Info> emulator.cpp:Emulator:68: Vulkan vkValidationSync: false
[Config] <Info> emulator.cpp:Emulator:69: Vulkan vkValidationGpu: false
[Config] <Info> emulator.cpp:Emulator:70: Vulkan rdocEnable: false
[Config] <Info> emulator.cpp:Emulator:71: Vulkan rdocMarkersEnable: false
[Config] <Info> emulator.cpp:Emulator:72: Vulkan crashDiagnostics: false
[Kernel.Vmm] <Info> address_space.cpp:Impl:352: System managed virtual memory region: 0x400000 - 0x7ffffbfff
[Kernel.Vmm] <Info> address_space.cpp:Impl:355: System reserved virtual memory region: 0x7ffffc000 - 0xfffffffff
[Kernel.Vmm] <Info> address_space.cpp:Impl:358: User virtual memory region: 0x1000000000 - 0x10fffffffff
[Kernel.Vmm] <Info> memory.cpp:SetupMemoryRegions:50: Configured memory regions: flexible size = 0x1c000000, direct size = 0x120000000
[Kernel.Vmm] <Info> memory.cpp:MemoryManager:35: Usable memory address space: 1087_GB
[Loader] <Info> emulator.cpp:Run:126: Game id: CUSA01113 Title: Gravity Rush™ Remastered
[Loader] <Info> emulator.cpp:Run:129: Fw: 0x4500000 App Version: 01.00
Segmentation fault (core dumped)
```
