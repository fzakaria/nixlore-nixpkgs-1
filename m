From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Tue, 14 May 2024 03:30:09 +0000
Message-ID: <311198.c2109208659@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2109208659
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryneeverett Also locking the input in the 2 pkgs to Python 3.9 would probably be an issue as if you would build other packages (with Python312), then I don't know if that would still work.

The best would be to use `berkeleydb` if Python >=3.9 else use `bsddb3` but if we can ditch `bsddb3` fully, then this might be better and less overhead for maintaining pkgs.
