From: "StridBot" <StridBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libs3: fix cross compilation, pkgs/by-name migration
Date: Thu, 15 Aug 2024 06:20:59 +0000
Message-ID: <334233.c2290745493@nixpkgs.nixlore.dev>
In-Reply-To: <334233@nixpkgs.nixlore.dev>
References: <334233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334233#issuecomment-2290745493
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334233` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- quickgui
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  1 package built:

- libs3
