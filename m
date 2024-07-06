From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build
Date: Sat, 06 Jul 2024 16:50:09 +0000
Message-ID: <325059.c2211817301@nixpkgs.nixlore.dev>
In-Reply-To: <325059@nixpkgs.nixlore.dev>
References: <325059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325059#issuecomment-2211817301
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325059` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- quickgui

  10 packages built:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

Failure details:
![image](https://github.com/NixOS/nixpkgs/assets/5861043/edb41e10-bc33-4692-9bd0-35ae1c838ccc)

`glusterfs` [fails to build in master](https://termbin.com/rvqq).

This breakage is unrelated to this PR.

`glusterfs` was fixed in #325229
