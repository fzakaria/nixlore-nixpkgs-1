From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 15 Jun 2024 15:34:21 +0000
Message-ID: <311198.r2120528393@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#pullrequestreview-2120528393
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please change the commit messages (and the PR title also) to use `python39Packages.bsddb3` and `python312Packages.berkeleydb`.

~~It looks like `pythonPackages` (without the number) is for `python2`. This might be why `buildPythonPackage` was not defined in the CI, since I guess it doesn't work on `python2` and it was trying to use it.~~ <--- This is wrong, sorry

Not sure why the CI was failing...

*Just using `python3Packages` is not really acceptable, since IIRC the CI isn't allowed to use aliases*
