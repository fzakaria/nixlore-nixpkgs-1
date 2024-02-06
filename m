From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2023.3 -> 2024.0
Date: Tue, 06 Feb 2024 16:50:20 +0000
Message-ID: <286737.c1930343353@nixpkgs.nixlore.dev>
In-Reply-To: <286737@nixpkgs.nixlore.dev>
References: <286737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286737#issuecomment-1930343353
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
warning: unused option: CFI_CLANG
warning: unused option: CONFIG_LDISC_AUTOLOAD
warning: unused option: FW_LOADER_COMPRESS
warning: unused option: INET_DIAG_DESTROY
warning: unused option: INET_MPTCP_DIAG
warning: unused option: INET_RAW_DIAG
warning: unused option: INET_TCP_DIAG
warning: unused option: INET_UDP_DIAG
error: unused option: INIT_ON_ALLOC_DEFAULT_ON
error: unused option: INIT_ON_FREE_DEFAULT_ON
warning: unused option: IOMMU_DEFAULT_DMA_LAZY
warning: unused option: IOMMU_DEFAULT_DMA_STRICT
warning: unused option: IO_STRICT_DEVMEM
warning: unused option: SECURITY_WRITABLE_HOOKS
warning: unused option: SLS
warning: unused option: STRICT_DEVMEM
error: unused option: UBSAN_BOUNDS
warning: unused option: UBSAN_LOCAL_BOUNDS
error: unused option: UBSAN_TRAP
error: unused option: ZERO_CALL_USED_REGS
```

That's the build error on hardened kernels, during the config step.
