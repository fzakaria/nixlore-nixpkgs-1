From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Tue, 14 May 2024 14:27:26 +0000
Message-ID: <311198.c2110392837@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2110392837
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's going wrong with the communication here. We seem to have a different understanding of "locking" a dependency and perhaps that terminology isn't helpful.

Exaile *does* support berkeleydb. Your initial change was unproblematic for exaile. It was the other packages I was expressing concern for.

> @ryneeverett it was not confirmed that `gramps` does not support `berkeleydb`

I think you should err on the side of not breaking things. However, there are few enough packages here that it's easy enough to check each one. A quick search indicates that gramps supports both bsdd3 and berkeleydb: https://github.com/search?q=repo%3Agramps-project%2Fgramps%20berkeleydb&type=code
