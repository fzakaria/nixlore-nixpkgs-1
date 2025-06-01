From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] linuxPackages.openafs: Patch for Linux kernel 6.15
Date: Sun, 01 Jun 2025 08:42:31 +0000
Message-ID: <411616.c2926830924@nixpkgs.nixlore.dev>
In-Reply-To: <411616@nixpkgs.nixlore.dev>
References: <411616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411616#issuecomment-2926830924
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linuxKernel.packages.linux_5_4.openafs` on aarch64 seems to be a regression.

It fails with:

```
GOT: make: Leaving directory '/build/linux-5.4.293'
warning: unused option: 9P_FSCACHE
error: option not set correctly: CROS_EC (wanted 'm', got 'y')
error: unused option: DEVICE_PRIVATE
error: unused option: DRM_AMD_DC_DCN1_0
error: unused option: DRM_AMD_DC_DCN2_0
error: unused option: DRM_AMD_DC_DCN2_1
error: unused option: DRM_NOUVEAU_SVM
warning: unused option: DRM_VBOXVIDEO
error: unused option: KERNEL_XZ
warning: unused option: KEXEC_JUMP
error: unused option: MEMORY_HOTREMOVE
error: unused option: NET_ACT_BPF
warning: unused option: PARAVIRT_SPINLOCKS
error: unused option: PCI_P2PDMA
warning: unused option: PCI_XEN
error: unused option: RANDOM_TRUST_CPU
warning: unused option: VBOXGUEST
warning: unused option: XEN_HAVE_PVMMU
warning: unused option: XEN_MCE_LOG
warning: unused option: XEN_PVH
warning: unused option: XEN_PVHVM
warning: unused option: XEN_SAVE_RESTORE
error: unused option: ZONE_DEVICE
```
