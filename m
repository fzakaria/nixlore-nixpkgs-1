From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Mon, 22 Apr 2024 06:22:41 +0000
Message-ID: <305920.c2068578914@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2068578914
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably backport https://github.com/llvm/llvm-project/commit/61b13e0dfe1b476d9bf0fe477983be8471cfd26b for good measure, will try after `composable_kernel` finishes building.
