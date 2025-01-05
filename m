From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross for riscv64-linux
Date: Sun, 05 Jan 2025 20:27:32 +0000
Message-ID: <371240.c2571741919@nixpkgs.nixlore.dev>
In-Reply-To: <371240@nixpkgs.nixlore.dev>
References: <371240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371240#issuecomment-2571741919
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upstream prefers https://lore.kernel.org/linux-riscv/20240927131355.350918-1-bjorn@kernel.org/ and https://lore.kernel.org/linux-riscv/20241106193208.290067-1-bjorn@kernel.org/ per the discussion in https://patchwork.kernel.org/project/linux-riscv/patch/mvm5xq44bqh.fsf@suse.de/; should we apply those instead?
