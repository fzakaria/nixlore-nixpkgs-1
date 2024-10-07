From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oath-toolkit: 2.6.11 -> 2.6.12, migrate to by-name
Date: Mon, 07 Oct 2024 18:58:21 +0000
Message-ID: <346617.r2352712798@nixpkgs.nixlore.dev>
In-Reply-To: <346617@nixpkgs.nixlore.dev>
References: <346617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346617#pullrequestreview-2352712798
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I made some quick tests in a VM, it looks good.

Upstream advisory:
https://www.nongnu.org/oath-toolkit/CVE-2024-47191.html

Changelog:
https://gitlab.com/oath-toolkit/oath-toolkit/-/blob/oath-toolkit-2.6.12/NEWS?ref_type=tags

Result of `nixpkgs-review pr 346617` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- quickgui
- quickgui.debug
- quickgui.pubcache

  21 packages built:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- krunner-pass
- oath-toolkit
- passExtensions.pass-otp
- plasma-pass
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- rofi-pass
- rofi-pass-wayland
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sogo

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
