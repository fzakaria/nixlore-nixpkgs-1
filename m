From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_xen:_4.19.0-unstable-2024-11-12_=E2=86=92_4.19.?= =?utf-8?q?1?=
Date: Sat, 07 Dec 2024 20:07:54 +0000
Message-ID: <362847.c2525296774@nixpkgs.nixlore.dev>
In-Reply-To: <362847@nixpkgs.nixlore.dev>
References: <362847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362847#issuecomment-2525296774
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xtf` tests will fail since our `qemu-dm`... doesn't exist, but my usual battery of PV(H) VMs work.

It's Saturday so nobody is working on Xen, but I hope to have the revert upstreamed soon.
