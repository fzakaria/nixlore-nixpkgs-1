From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Wed, 27 Aug 2025 12:55:28 +0000
Message-ID: <413255.c3228100904@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3228100904
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andre4ik3 is there any reference configuration for running steam with fex-emu on nixos, I tried this fex module https://github.com/NixOS/nixpkgs/pull/379544, and install steam via `nix profile install nixpkgs#legacyPackages.x86_64-linux.steam`.
However, i can not launch steam as steam.sh complain
```
Steam logging initialized: directory: /home/qbisi/.local/share/Steam/logs

XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf5904370
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf5902cc0
08/27 20:49:11 minidumps folder is set to /tmp/dumps
08/27 20:49:11 Init: Installing breakpad exception handler for appid(steamsysinfo)/version(1751405894)/tid(48489)
Running query: 1 - GpuTopology
CVulkanTopology: failed create vulkan instance: -9
CVulkanTopology: failed to create vulkan instanceFailed to query vulkan gpu topology

Failed to query vulkan gpu topology
Response: 
Exit code: -2
```
Should i use a rootfs for nixos?
