From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zfs: rename zfsStable -> zfs_2_2; zfsUnstable -> zfs_unstable; remove enableUnstable option in favor of package
Date: Fri, 01 Mar 2024 14:55:42 +0000
Message-ID: <291951.c1973342365@nixpkgs.nixlore.dev>
In-Reply-To: <291951@nixpkgs.nixlore.dev>
References: <291951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291951#issuecomment-1973342365
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build zfs_2_2 zfs_2_2.passthru.tests zfs_unstable zfs_unstable.passthru.tests
