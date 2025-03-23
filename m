From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xf86videovmware: fix 3d support with mesa
Date: Sun, 23 Mar 2025 19:44:51 +0000
Message-ID: <392492.c2746386519@nixpkgs.nixlore.dev>
In-Reply-To: <392492@nixpkgs.nixlore.dev>
References: <392492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392492#issuecomment-2746386519
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XA is an old, [basically unmaintained](https://gitlab.freedesktop.org/mesa/mesa/-/commits/main/src/gallium/frontends/xa?ref_type=heads), vmware-only code path. This DDX is the _only_ driver that even uses it. Also, as far as I can tell, open-vm-tools should propagate resolution settings to the kernel: https://github.com/vmware/open-vm-tools/blob/739c5a2f4bfd4cdda491e6a6f6869d88c0bd6972/open-vm-tools/services/plugins/resolutionKMS/resolutionKMS.c and
