From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 06 May 2025 20:34:10 +0000
Message-ID: <401807.c2855904495@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2855904495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ROCm build now fails with the following error:
> > ```
> > In file included from /build/pytorch/aten/src/ATen/native/hip/bgemm_kernels/bgemm_kernel_bf16bf16bf16_128_128x16x64_16x16_4x1_8x16x1_8x16x1_1x16x1x8_2_Intrawave_v2.hip:3:
> > In file included from /build/pytorch/aten/src/ATen/native/hip/bgemm_kernels/bgemm_kernel_template.h:6:
> > In file included from /build/pytorch/aten/src/ATen/native/hip/ck_types.h:19:
> > /build/pytorch/aten/src/ATen/../../../third_party/composable_kernel/include/ck/ck.hpp:6:10: fatal error: 'ck/config.h' file not found
> >     6 | #include "ck/config.h"
> >       |          ^~~~~~~~~~~~~
> > ```
> 
> Let's mark it as broken (it was not even evaluating before). I think we should be able to merge this now.

-> CORRECTION: We should merge this **after the 25.05 branch-off**.
