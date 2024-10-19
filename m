From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zfs=5Funstable:_2.2.6_=E2=86=92_2.3.0-rc2?=
Date: Sat, 19 Oct 2024 09:51:37 +0000
Message-ID: <348703.c2423729804@nixpkgs.nixlore.dev>
In-Reply-To: <348703@nixpkgs.nixlore.dev>
References: <348703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348703#issuecomment-2423729804
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would wait with this for now https://github.com/openzfs/zfs/issues/16631
I'm using the current version in nixpkgs with `nixpkgs.config.allowBroken = true;` and it works fine, I would just bump the compatible Linux version instead until upstream resolves the corruption issue
