From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] oath-toolkit: 2.6.11 -> 2.6.12, migrate to by-name
Date: Fri, 11 Oct 2024 18:38:24 +0000
Message-ID: <347151.r2363380147@nixpkgs.nixlore.dev>
In-Reply-To: <347151@nixpkgs.nixlore.dev>
References: <347151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347151#pullrequestreview-2363380147
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Suitable for a backport, some quick tests in a VM did not reveal an issue.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347151`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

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
- quickgui
- rofi-pass
- rofi-pass-wayland
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sogo

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
