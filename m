From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: default disable zfs_dmu_offset_next_sync to avoid data corruption
Date: Sun, 26 Nov 2023 23:57:18 +0000
Message-ID: <270275.c1826944982@nixpkgs.nixlore.dev>
In-Reply-To: <270275@nixpkgs.nixlore.dev>
References: <270275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270275#issuecomment-1826944982
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed with this; it cuts the incidence rate of this corruption to something like 1 in 10 million in my testing from 1 in 10,000 (obviously while trying to force it)

https://github.com/openzfs/zfs/issues/15526#issuecomment-1826196691
