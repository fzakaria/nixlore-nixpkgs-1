From: "jpalharini" <jpalharini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_zfs=5Funstable_2.3.0-rc2_=E2=86=92_2.3.0-rc?= =?utf-8?q?3?=
Date: Fri, 08 Nov 2024 20:02:50 +0000
Message-ID: <354578.c2465659465@nixpkgs.nixlore.dev>
In-Reply-To: <354578@nixpkgs.nixlore.dev>
References: <354578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354578#issuecomment-2465659465
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Full release notes](https://github.com/openzfs/zfs/releases/tag/zfs-2.3.0-rc3)

This adds support for Direct IO (O_DIRECT), which can increase performance significantly in NVMe drives.

I'm happy to tackle this over the weekend (if I can figure out how, since I'm still a beginner in Nix-land).
