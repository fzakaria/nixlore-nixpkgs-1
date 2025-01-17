From: "al42and" <al42and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gromacs with HIP/SYCL/ACPP support
Date: Fri, 17 Jan 2025 12:43:12 +0000
Message-ID: <373465.c2598286604@nixpkgs.nixlore.dev>
In-Reply-To: <373465@nixpkgs.nixlore.dev>
References: <373465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373465#issuecomment-2598286604
X-GitHub-Login: al42and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: `license: lgpl2.1+`

This depends on #360893 (for SYCL/AdaptiveCpp route, NVIDIA and AMD GPU support) or #245031 (SYCL/DPC++ route, Intel GPU support, slightly worse NVIDIA and AMD GPU support). There is also native HIP support planned in the next GROMACS release, but SYCL/AdaptiveCpp will most likely remain the recommended way to use AMD GPUs.
