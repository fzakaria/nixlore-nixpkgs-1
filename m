From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Tue, 14 May 2024 03:27:49 +0000
Message-ID: <311198.c2109206844@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2109206844
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryneeverett I don't see much package using `bsddb3` beside `gramps` and your package right now, I'm not sure locking it might be necessary for just 2 packages, but we can keep using it in case `berkeleydb` breaks `gramps` I guess.
