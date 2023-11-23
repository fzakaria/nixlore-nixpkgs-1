From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.0 -> 2.2.1; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Thu, 23 Nov 2023 15:12:03 +0000
Message-ID: <269097.c1824593231@nixpkgs.nixlore.dev>
In-Reply-To: <269097@nixpkgs.nixlore.dev>
References: <269097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269097#issuecomment-1824593231
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, the tuneable is meant to resolve the data corruption from block cloning (if it is from block cloning) https://github.com/openzfs/zfs/issues/15526#issuecomment-1823737998. But yeah disabling block cloning as well is probably better at this point.

v2.2.1 surfaces another problem (on a specific setup) which does not seem to be related.
