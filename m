From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs_2_2: 2.2.3 -> 2.2.4; zfs_unstable: 2.2.3-unstable-2024-04-09 -> 2.2.4; python3Packages.py-libzfs: 22.12.4.2 -> 24.04.0
Date: Fri, 03 May 2024 13:01:54 +0000
Message-ID: <308642.c2092973856@nixpkgs.nixlore.dev>
In-Reply-To: <308642@nixpkgs.nixlore.dev>
References: <308642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308642#issuecomment-2092973856
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot replicate; ceph successfully builds on x86_64-linux on this branch, based off latest master ([5c95d72](https://github.com/NixOS/nixpkgs/commit/5c95d720282c70aae65447fe21c380a319010d17)).

Exciting!  I had other drvs now failing due to running out of space, so that may have been it (though it would be a strange way for the issue to manifest)
Killed the rebuild run due to that, still OK to merge as far as I'm concerned
