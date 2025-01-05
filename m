From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross for riscv64-linux
Date: Sun, 05 Jan 2025 20:29:36 +0000
Message-ID: <371240.c2571742403@nixpkgs.nixlore.dev>
In-Reply-To: <371240@nixpkgs.nixlore.dev>
References: <371240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371240#issuecomment-2571742403
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like upstream prefers https://lore.kernel.org/linux-riscv/20240927131355.350918-1-bjorn@kernel.org/ and https://lore.kernel.org/linux-riscv/20241106193208.290067-1-bjorn@kernel.org/ per the discussion in https://patchwork.kernel.org/project/linux-riscv/patch/mvm5xq44bqh.fsf@suse.de/; should we apply those instead?

Those aren't fixing the cross build...
