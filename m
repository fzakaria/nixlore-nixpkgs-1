From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.3.1 -> 1.3.3
Date: Fri, 17 Nov 2023 04:58:30 +0000
Message-ID: <267895.r1736045034@nixpkgs.nixlore.dev>
In-Reply-To: <267895@nixpkgs.nixlore.dev>
References: <267895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267895#pullrequestreview-1736045034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on

- [x] `x86_64-linux`

Smoke-check

```
# /nix/store/fm852wpvazqz0h688947svszlm9fm3i0-bcachefs-tools-1.3.3/bin/bcachefs fs usage -h /mnt/yuge
Size:                       51.9 TiB
Used:                       28.5 TiB
Online reserved:            2.07 GiB

Data type       Required/total  Devices
btree:          1/3             [sdd1 sde1 nvme0n1]          599 MiB
btree:          1/3             [sde1 sdg1 sdj1]            53.7 GiB
btree:          1/3             [sdd1 sde1 sdg1]            53.6 GiB
btree:          1/3             [sdd1 sdg1 nvme0n1]          768 KiB
btree:          1/3             [sdd1 sde1 sdj1]            53.6 GiB
btree:          1/3             [sdd1 sdg1 sdj1]            53.6 GiB
btree:          1/3             [sdd1 nvme0n1 nvme2n1]      34.0 GiB
btree:          1/3             [sde1 sdj1 nvme2n1]          768 KiB
user:           1/2             [sde1 nvme2n1]              4.45 MiB
user:           1/2             [sdd1 sdg1]                 9.88 MiB
user:           1/2             [sdj1 sdf1]                 5.15 MiB
user:           1/2             [sdd1 sdf1]                 9.00 MiB
user:           1/2             [sdg1 nvme2n1]              8.00 MiB
user:           1/2             [sdd1 nvme0n1]              13.9 MiB
user:           1/2             [sde1 sdj1]                 13.2 MiB
user:           1/2             [sdg1 sdj1]                 7.23 MiB
user:           1/2             [sdj1 nvme0n1]              2.17 MiB
user:           1/2             [nvme0n1 sdf1]              4.09 MiB
user:           1/2             [sdd1 sde1]                 19.9 MiB
user:           1/2             [sdd1 sdj1]                 9.75 MiB
user:           1/2             [sdd1 nvme2n1]              6.00 MiB
user:           1/2             [sde1 sdg1]                 8.19 MiB
user:           1/2             [sde1 nvme0n1]              3.41 MiB
user:           1/2             [sde1 sdf1]                 2.00 MiB
user:           1/2             [sdg1 nvme0n1]              5.47 MiB
user:           1/2             [sdg1 sdf1]                 6.00 MiB
user:           1/2             [sdj1 nvme2n1]              3.20 MiB
user:           1/2             [nvme2n1 sdf1]              5.82 MiB
user:           3/4             [sdd1 sde1 sdg1 sdj1]       18.5 TiB
user:           5/6             [sdd1 sde1 sdg1 sdj1 nvme0n1 nvme2n1] 2.97 TiB
parity:         3/4             [sdd1 sde1 sdg1 sdj1]       6.17 TiB
parity:         5/6             [sdd1 sde1 sdg1 sdj1 nvme0n1 nvme2n1] 608 GiB
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
