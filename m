From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.2.2_=E2=86=92_2.2.3-unstable-202?= =?utf-8?q?4-01-22?=
Date: Thu, 25 Jan 2024 17:05:10 +0000
Message-ID: <283730.c1910627503@nixpkgs.nixlore.dev>
In-Reply-To: <283730@nixpkgs.nixlore.dev>
References: <283730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283730#issuecomment-1910627503
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable ZFS is now also compatible with Linux 6.2+ on aarch64, we could consider dropping `boot.zfs.removeLinuxDRM`

https://github.com/openzfs/zfs/pull/15711
https://github.com/openzfs/zfs/pull/15748#issuecomment-1887066949
