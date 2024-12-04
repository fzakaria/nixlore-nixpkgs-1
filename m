From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.11.5-zen1 -> v6.12.1-zen1; linuxKernel.kernels.linux_lqx: 6.11.5-lqx1 -> v6.12.1-lqx1
Date: Wed, 04 Dec 2024 10:53:18 +0000
Message-ID: <361041.c2516963692@nixpkgs.nixlore.dev>
In-Reply-To: <361041@nixpkgs.nixlore.dev>
References: <361041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361041#issuecomment-2516963692
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JerrySM64 @Arsalan2356 sometimes someone merges something that breaks `master` branch, so the eval from your PR fails even if it is not your fault. In those cases, generally just running `@ofborg eval` (like I did) is sufficient to fix the issues (of course, only if the issue is solved in `master`, because `@ofborg eval` merges the `master` branch in the PR branch before evaluating).

There is the rare case where eval fails for no reason, but generally when this happens we have a less specific error from evaluation (like a segmentation fault or something).
