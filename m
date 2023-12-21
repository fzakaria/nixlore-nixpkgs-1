From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linux kernels 2023-12-20
Date: Thu, 21 Dec 2023 01:54:11 +0000
Message-ID: <275670.c1865367186@nixpkgs.nixlore.dev>
In-Reply-To: <275670@nixpkgs.nixlore.dev>
References: <275670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275670#issuecomment-1865367186
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6.8-hardened failed during config with

```
GOT: make: Leaving directory '/build/linux-6.6.8'
error: unused option: DEBUG_CREDENTIALS
warning: unused option: DEBUG_INFO_BTF
warning: unused option: GCC_PLUGIN_STRUCTLEAK
warning: unused option: GCC_PLUGIN_STRUCTLEAK_BYREF_ALL
warning: unused option: INET_DIAG_DESTROY
warning: unused option: INET_MPTCP_DIAG
warning: unused option: INET_RAW_DIAG
warning: unused option: INET_TCP_DIAG
warning: unused option: INET_UDP_DIAG
warning: unused option: IO_STRICT_DEVMEM
warning: unused option: MODULE_ALLOW_BTF_MISMATCH
warning: unused option: SECURITY_WRITABLE_HOOKS
```
