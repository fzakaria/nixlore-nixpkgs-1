From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.logutils: patch outdated test
Date: Thu, 02 May 2024 22:47:26 +0000
Message-ID: <308634.c2091870980@nixpkgs.nixlore.dev>
In-Reply-To: <308634@nixpkgs.nixlore.dev>
References: <308634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308634#issuecomment-2091870980
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308634` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- qemu_full
- qemu_full.debug
- qemu_full.ga
- samba4Full
- samba4Full.dev
- samba4Full.man

  8 packages built:

- python311Packages.logutils
- python311Packages.logutils.dist
- python311Packages.pecan
- python311Packages.pecan.dist
- python312Packages.logutils
- python312Packages.logutils.dist
- python312Packages.pecan
- python312Packages.pecan.dist
