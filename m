From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross for riscv64-linux
Date: Sun, 05 Jan 2025 20:32:22 +0000
Message-ID: <371240.c2571743115@nixpkgs.nixlore.dev>
In-Reply-To: <371240@nixpkgs.nixlore.dev>
References: <371240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371240#issuecomment-2571743115
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the discussion on the list seems to imply that this series should fix cross:

* https://lore.kernel.org/linux-riscv/20240927131355.350918-1-bjorn@kernel.org/
* https://lore.kernel.org/linux-riscv/20240927131355.350918-2-bjorn@kernel.org/

and https://lore.kernel.org/linux-riscv/20241106193208.290067-1-bjorn@kernel.org/ should fix native builds. Does it not work for you even after applying all three?
