From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Mon, 27 May 2024 19:11:07 +0000
Message-ID: <311198.c2133952620@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2133952620
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryneeverett I thought it'd be useful to keep `bsddb3` if anyone would build an older release of `gramps` or `exaile` that doesn't support `berkeleydb` (`exaile` support it since the 6 December 2021) but I'm not sure if anyone would want to do that or if that would make 

I think you're probably right, it would be better to remove `bsddb3`, I can't really find a use case for building a very very old release for those packages. I did remove `bsddb3`.
