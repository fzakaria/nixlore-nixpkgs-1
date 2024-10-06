From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Sun, 06 Oct 2024 02:21:40 +0000
Message-ID: <341429.c2395263628@nixpkgs.nixlore.dev>
In-Reply-To: <341429@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#issuecomment-2395263628
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[hmmmmm](https://github.com/QubesOS/qubes-vmm-xen/blob/0f8d32f8e919c07d608947301100229a3cf7a2af/xen.spec.in#L451)

Considering Xen [explicitly says non-i386 DMs aren't well-tested](https://wiki.xenproject.org/wiki/QEMU_Upstream#Why_is_qemu-system-i386_used_even_on_x86_64_and_even_non-x86.3F), why is Qubes using x86_64?
