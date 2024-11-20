From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Wed, 20 Nov 2024 21:23:43 +0000
Message-ID: <357643.c2489569070@nixpkgs.nixlore.dev>
In-Reply-To: <357643@nixpkgs.nixlore.dev>
References: <357643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357643#issuecomment-2489569070
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 this [patch](https://github.com/Binary-Eater/open-gpu-kernel-modules/commit/8ac26d3c66ea88b0f80504bdd1e907658b41609d.patch) is [required](https://forums.developer.nvidia.com/t/patch-for-565-57-01-linux-kernel-6-12/313260) in order to make nvidia-open (565) to work on 6.12 kernel
