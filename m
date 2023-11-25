From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.0 -> 2.2.1; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Sat, 25 Nov 2023 17:34:08 +0000
Message-ID: <269097.c1826383549@nixpkgs.nixlore.dev>
In-Reply-To: <269097@nixpkgs.nixlore.dev>
References: <269097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269097#issuecomment-1826383549
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.2.1 affects users with zfs on LUKS, see https://github.com/openzfs/zfs/issues/15533

Reverting the commit mentioned in https://github.com/openzfs/zfs/issues/15533#issuecomment-1824963319 seems to fix it but only the user who bisected it confirmed it so far.

Until that gets more testing or investigation I would be more inclined for a 2.2.0 with the patches discussed from https://github.com/openzfs/zfs/issues/15526
