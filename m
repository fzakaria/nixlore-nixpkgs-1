From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tiny-cuda-nn: mark as broken when !cudaSupport
Date: Sat, 05 Apr 2025 10:28:34 +0000
Message-ID: <395593.c2780649151@nixpkgs.nixlore.dev>
In-Reply-To: <395593@nixpkgs.nixlore.dev>
References: <395593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395593#issuecomment-2780649151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I already knew this, thank you very @ConnorBaker for taking the time to explain this subtle behavior so precisely and clearly.

On my end, I only run `nixpkgs-review` once (without overriding `cudaSupport`). This means that I would still build `torchWithCuda`, but without the deep override.
The reason is that I simply lack the time and hardware to build such a high number of packages twice.
Packages like `magma` and `torch` are extremely heavy to build with `cudaSupport`.
