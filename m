From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Sun, 12 May 2024 13:55:07 +0000
Message-ID: <308093.c2106255016@nixpkgs.nixlore.dev>
In-Reply-To: <308093@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#issuecomment-2106255016
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I fixed everything, the test was failing due to a deprecated setup pytest function, upstream has fixed the issue however `ssh-mitm` requires `Paramiko` <3.4 as such the test was failing when building with `Python312`, I introduced a patch to fix this issue.

@Aleksanaa hash was correctly updated too and format was upgraded to `pyproject`, this fixed the weird error happening with the hash.

I believe this PR is ready to be reviewed and hopefully merged
