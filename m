From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 23 Dec 2024 18:41:16 +0000
Message-ID: <367695.c2560150609@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2560150609
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Resurrect binary compatibility patches for new COMGR

Please see https://github.com/GZGavinZhao/rocm-llvm-project/commits/solus-rocm-6.2.x for the patches and https://lists.debian.org/debian-ai/2024/12/msg00042.html for more details. I hope they apply cleanly on v6.3, but if not I think the changes are easy enough to manually rewrite them.

If you need patches for other components, please see `https://github.com/GZGavinZhao/<component-name>/commits/solus-rocm-6.2.x`. Every patch there is used by Solus's ROCm 6.2 stack. For example, for `rocm-clr`, that would be https://github.com/GZGavinZhao/clr/commits/solus-rocm-6.2.x. IIRC the components that require ISA compatibility patches are Comgr, clr, and rocBLAS.
