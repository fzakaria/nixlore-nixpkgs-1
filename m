From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Tue, 14 May 2024 01:12:53 +0000
Message-ID: <311198.c2109088014@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2109088014
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package I maintain -- exaile -- has supported berkeleydb for a long time now so this change is good. However, for others which don't yet support berkeleydb, wouldn't it be better to lock the input to python39 than to change to an input which will likely break them?
