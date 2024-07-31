From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Wed, 31 Jul 2024 00:04:37 +0000
Message-ID: <324693.c2259392969@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2259392969
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Dropped the dependency that wasn't compiling. I doubt anyone would actually use it.
- Dropped unused dependencies per an upstream review.
- Now passes `nixpkgs-hammering xen -e missing-patch-comment -e explicit-phases`.

---

Hopefully the final `nixpkgs-review`.

Result of `nixpkgs-review pr 324693` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libvmi
- qubes-core-vchan-xen

  45 packages built:

- qemu_xen (qemu_xen_4_19)
- qemu_xen.debug (qemu_xen_4_19.debug)
- qemu_xen.ga (qemu_xen_4_19.ga)
- qemu_xen_4_16
- qemu_xen_4_16.debug
- qemu_xen_4_16.ga
- qemu_xen_4_17
- qemu_xen_4_17.debug
- qemu_xen_4_17.ga
- qemu_xen_4_18
- qemu_xen_4_18.debug
- qemu_xen_4_18.ga
- xen
- xen-guest-agent
- xen-slim
- xen-slim.boot
- xen-slim.dev
- xen-slim.man
- xen.boot
- xen.dev
- xen.man
- xenPackages.xen_4_16
- xenPackages.xen_4_16-slim
- xenPackages.xen_4_16-slim.boot
- xenPackages.xen_4_16-slim.dev
- xenPackages.xen_4_16-slim.man
- xenPackages.xen_4_16.boot
- xenPackages.xen_4_16.dev
- xenPackages.xen_4_16.man
- xenPackages.xen_4_17
- xenPackages.xen_4_17-slim
- xenPackages.xen_4_17-slim.boot
- xenPackages.xen_4_17-slim.dev
- xenPackages.xen_4_17-slim.man
- xenPackages.xen_4_17.boot
- xenPackages.xen_4_17.dev
- xenPackages.xen_4_17.man
- xenPackages.xen_4_18
- xenPackages.xen_4_18-slim
- xenPackages.xen_4_18-slim.boot
- xenPackages.xen_4_18-slim.dev
- xenPackages.xen_4_18-slim.man
- xenPackages.xen_4_18.boot
- xenPackages.xen_4_18.dev
- xenPackages.xen_4_18.man
