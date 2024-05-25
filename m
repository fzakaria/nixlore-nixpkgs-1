From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 25 May 2024 17:08:13 +0000
Message-ID: <311198.c2131363579@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2131363579
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryneeverett do you agree with the latest changes ? 

I'm sorry also that there was a misunderstanding, I hope this is cleared up.

Basically, I believe that if an old release of `exaile` or `gramps` is overriden by some other, they could need `bsddb3`, this should help be to err on the safe side.
