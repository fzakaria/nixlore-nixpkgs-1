From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 01:06:35 +0000
Message-ID: <333948.r2249343189@nixpkgs.nixlore.dev>
In-Reply-To: <333948@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#pullrequestreview-2249343189
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great stuff as always! As ever, I don’t have the means to test this myself, but have read over the commits and checked the build. I have left some comments, but most are merely informative and none are at all blocking, so please do ping me in a day or so if I haven’t merged this regardless of any action on or response to them.

I don’t really feel any of these commits would be better squashed. Thank you for making well‐factored PRs that are easy to review commit‐by‐commit.

Result of `nixpkgs-review pr 333948` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libvmi
- qubes-core-vchan-xen

  53 packages built:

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
- xen (xenPackages.xen_4_19)
- xen-guest-agent
- xen-slim (xenPackages.xen_4_19-slim)
- xen-slim.boot (xenPackages.xen_4_19-slim.boot)
- xen-slim.dev (xenPackages.xen_4_19-slim.dev)
- xen-slim.doc (xenPackages.xen_4_19-slim.doc)
- xen-slim.man (xenPackages.xen_4_19-slim.man)
- xen.boot (xenPackages.xen_4_19.boot)
- xen.dev (xenPackages.xen_4_19.dev)
- xen.doc (xenPackages.xen_4_19.doc)
- xen.man (xenPackages.xen_4_19.man)
- xenPackages.xen_4_16
- xenPackages.xen_4_16-slim
- xenPackages.xen_4_16-slim.boot
- xenPackages.xen_4_16-slim.dev
- xenPackages.xen_4_16-slim.doc
- xenPackages.xen_4_16-slim.man
- xenPackages.xen_4_16.boot
- xenPackages.xen_4_16.dev
- xenPackages.xen_4_16.doc
- xenPackages.xen_4_16.man
- xenPackages.xen_4_17
- xenPackages.xen_4_17-slim
- xenPackages.xen_4_17-slim.boot
- xenPackages.xen_4_17-slim.dev
- xenPackages.xen_4_17-slim.doc
- xenPackages.xen_4_17-slim.man
- xenPackages.xen_4_17.boot
- xenPackages.xen_4_17.dev
- xenPackages.xen_4_17.doc
- xenPackages.xen_4_17.man
- xenPackages.xen_4_18
- xenPackages.xen_4_18-slim
- xenPackages.xen_4_18-slim.boot
- xenPackages.xen_4_18-slim.dev
- xenPackages.xen_4_18-slim.doc
- xenPackages.xen_4_18-slim.man
- xenPackages.xen_4_18.boot
- xenPackages.xen_4_18.dev
- xenPackages.xen_4_18.doc
- xenPackages.xen_4_18.man

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
