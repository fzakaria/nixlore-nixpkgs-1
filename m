From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.riscv-multiplatform: linux-kernel config improvements
Date: Mon, 03 Jun 2024 17:39:07 +0000
Message-ID: <316724.r2094499673@nixpkgs.nixlore.dev>
In-Reply-To: <316724@nixpkgs.nixlore.dev>
References: <316724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316724#pullrequestreview-2094499673
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great, works for me on VisionFive2 board without manually force `        PINCTRL_STARFIVE_JH7110_SYS = yes;`. Kernel is booting fine :+1:

Reviewed-by: onny <onny@users.noreply.github.com>
