From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 595.44.16 -> 621.73.04
Date: Fri, 11 Dec 2026 20:37:02 +0000
Message-ID: <597965.c7634037666@nixpkgs.nixlore.dev>
In-Reply-To: <597965@nixpkgs.nixlore.dev>
References: <597965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597965#issuecomment-7634037666
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597965 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `c75dd552c199e35336496ec17e34753717f1dbc3`

---
### `x86_64-linux`

  ✅ 9 packages built:

- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_7_3.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_7_3.nvidia_x11_vulkan_beta, linuxPackages_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod.nvidia_x11_vulkan_beta, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta, linuxPackages_zen.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
