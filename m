From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 05 Apr 2025 18:50:57 +0000
Message-ID: <393287.r2744965866@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#pullrequestreview-2744965866
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't say anything about limine changes, but have switched my coreboot payload from edk2+systemd-boot to heads, written a custom boot generator script, and it have successfully booted build xen-qubes multiboot image

https://gist.github.com/CertainLach/d3a5e42500c58451544c363f7265bea1

Thanks!

Reviewed-by: CertainLach <CertainLach@users.noreply.github.com>
