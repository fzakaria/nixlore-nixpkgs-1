From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.python3Packages.myst-parser
Date: Sat, 08 Mar 2025 13:06:01 +0000
Message-ID: <387297.c2708273254@nixpkgs.nixlore.dev>
In-Reply-To: <387297@nixpkgs.nixlore.dev>
References: <387297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387297#issuecomment-2708273254
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue locally but this is not related to `myst-parser` but rather to `pytest-regressions` as the issue raises during the later checking phase. This issue has been reported in upstream repo, see https://github.com/ESSS/pytest-regressions/issues/156.
