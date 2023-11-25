From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: backport patches for block cloning tunable and default disable; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Sat, 25 Nov 2023 00:53:23 +0000
Message-ID: <269465.c1826172006@nixpkgs.nixlore.dev>
In-Reply-To: <269465@nixpkgs.nixlore.dev>
References: <269465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269465#issuecomment-1826172006
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may want to wait for 2.2.2? Block cloning does not appear to be the issue, and there is a partial mitigation for 2.2.0 or prevoius versions in `boot.kernelParams = [ "zfs.zfs_dmu_offset_next_sync=0" ];`.
