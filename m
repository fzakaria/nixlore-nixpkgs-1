From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python311Packages.dissect: 3.14 -> 3.15
Date: Fri, 12 Jul 2024 19:44:00 +0000
Message-ID: <324656.c2226249011@nixpkgs.nixlore.dev>
In-Reply-To: <324656@nixpkgs.nixlore.dev>
References: <324656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324656#issuecomment-2226249011
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 324656` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python311Packages.dissect
- python311Packages.dissect-cobaltstrike
- python311Packages.dissect-cobaltstrike.dist
- python311Packages.dissect.dist
- python312Packages.dissect
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.dissect.dist

  112 packages built:

- acquire (python312Packages.acquire)
- acquire.dist (python312Packages.acquire.dist)
- python311Packages.acquire
- python311Packages.acquire.dist
- python311Packages.dissect-archive
- python311Packages.dissect-archive.dist
- python311Packages.dissect-btrfs
- python311Packages.dissect-btrfs.dist
- python311Packages.dissect-cim
- python311Packages.dissect-cim.dist
- python311Packages.dissect-clfs
- python311Packages.dissect-clfs.dist
- python311Packages.dissect-cstruct
- python311Packages.dissect-cstruct.dist
- python311Packages.dissect-esedb
- python311Packages.dissect-esedb.dist
- python311Packages.dissect-etl
- python311Packages.dissect-etl.dist
- python311Packages.dissect-eventlog
- python311Packages.dissect-eventlog.dist
- python311Packages.dissect-evidence
- python311Packages.dissect-evidence.dist
- python311Packages.dissect-executable
- python311Packages.dissect-executable.dist
- python311Packages.dissect-extfs
- python311Packages.dissect-extfs.dist
- python311Packages.dissect-fat
- python311Packages.dissect-fat.dist
- python311Packages.dissect-ffs
- python311Packages.dissect-ffs.dist
- python311Packages.dissect-hypervisor
- python311Packages.dissect-hypervisor.dist
- python311Packages.dissect-jffs
- python311Packages.dissect-jffs.dist
- python311Packages.dissect-ntfs
- python311Packages.dissect-ntfs.dist
- python311Packages.dissect-ole
- python311Packages.dissect-ole.dist
- python311Packages.dissect-regf
- python311Packages.dissect-regf.dist
- python311Packages.dissect-shellitem
- python311Packages.dissect-shellitem.dist
- python311Packages.dissect-sql
- python311Packages.dissect-sql.dist
- python311Packages.dissect-squashfs
- python311Packages.dissect-squashfs.dist
- python311Packages.dissect-target
- python311Packages.dissect-target.dist
- python311Packages.dissect-thumbcache
- python311Packages.dissect-thumbcache.dist
- python311Packages.dissect-util
- python311Packages.dissect-util.dist
- python311Packages.dissect-vmfs
- python311Packages.dissect-vmfs.dist
- python311Packages.dissect-volume
- python311Packages.dissect-volume.dist
- python311Packages.dissect-xfs
- python311Packages.dissect-xfs.dist
- python312Packages.dissect-archive
- python312Packages.dissect-archive.dist
- python312Packages.dissect-btrfs
- python312Packages.dissect-btrfs.dist
- python312Packages.dissect-cim
- python312Packages.dissect-cim.dist
- python312Packages.dissect-clfs
- python312Packages.dissect-clfs.dist
- python312Packages.dissect-cstruct
- python312Packages.dissect-cstruct.dist
- python312Packages.dissect-esedb
- python312Packages.dissect-esedb.dist
- python312Packages.dissect-etl
- python312Packages.dissect-etl.dist
- python312Packages.dissect-eventlog
- python312Packages.dissect-eventlog.dist
- python312Packages.dissect-evidence
- python312Packages.dissect-evidence.dist
- python312Packages.dissect-executable
- python312Packages.dissect-executable.dist
- python312Packages.dissect-extfs
- python312Packages.dissect-extfs.dist
- python312Packages.dissect-fat
- python312Packages.dissect-fat.dist
- python312Packages.dissect-ffs
- python312Packages.dissect-ffs.dist
- python312Packages.dissect-hypervisor
- python312Packages.dissect-hypervisor.dist
- python312Packages.dissect-jffs
- python312Packages.dissect-jffs.dist
- python312Packages.dissect-ntfs
- python312Packages.dissect-ntfs.dist
- python312Packages.dissect-ole
- python312Packages.dissect-ole.dist
- python312Packages.dissect-regf
- python312Packages.dissect-regf.dist
- python312Packages.dissect-shellitem
- python312Packages.dissect-shellitem.dist
- python312Packages.dissect-sql
- python312Packages.dissect-sql.dist
- python312Packages.dissect-squashfs
- python312Packages.dissect-squashfs.dist
- python312Packages.dissect-target
- python312Packages.dissect-target.dist
- python312Packages.dissect-thumbcache
- python312Packages.dissect-thumbcache.dist
- python312Packages.dissect-util
- python312Packages.dissect-util.dist
- python312Packages.dissect-vmfs
- python312Packages.dissect-vmfs.dist
- python312Packages.dissect-volume
- python312Packages.dissect-volume.dist
- python312Packages.dissect-xfs
- python312Packages.dissect-xfs.dist
