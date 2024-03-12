From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_aiosql:_10.1_=E2=86=92_10.2,_run_more_tests,_re?= =?utf-8?q?move_pg8000_from_propagatedBuildInputs?=
Date: Tue, 12 Mar 2024 06:40:19 +0000
Message-ID: <293718.c1990869581@nixpkgs.nixlore.dev>
In-Reply-To: <293718@nixpkgs.nixlore.dev>
References: <293718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293718#issuecomment-1990869581
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And if you did that, you probably have it available anyway.

Fair enough. 

> Will it work if I patch that dependency in this PR?

It should. GIve it a try with `pythonRelaxDepsHook`.
