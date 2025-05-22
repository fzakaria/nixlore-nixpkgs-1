From: "nicolasdumitru" <nicolasdumitru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.kernels.linux_6_14: wifi (hospot) connections fail
Date: Thu, 22 May 2025 19:46:41 +0000
Message-ID: <409858.c2902381657@nixpkgs.nixlore.dev>
In-Reply-To: <409858@nixpkgs.nixlore.dev>
References: <409858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409858#issuecomment-2902381657
X-GitHub-Login: nicolasdumitru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the relevant part of lspci's output:
```
63:00.0 Network controller: MEDIATEK Corp. Device 7925
	Subsystem: Foxconn International, Inc. Device e10c
	Flags: bus master, fast devsel, latency 0, IRQ 128, IOMMU group 18
	Memory at dd800000 (64-bit, non-prefetchable) [size=2M]
	Memory at dda00000 (64-bit, non-prefetchable) [size=32K]
	Capabilities: <access denied>
	Kernel driver in use: mt7925e
	Kernel modules: mt7925e
```
Feel free to ask me if you need any additional information.
