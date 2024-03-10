From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_aiosql:_10.1_=E2=86=92_10.2,_run_more_tests,_re?= =?utf-8?q?move_pg8000_from_propagatedBuildInputs?=
Date: Sun, 10 Mar 2024 21:19:33 +0000
Message-ID: <293718.c1987366071@nixpkgs.nixlore.dev>
In-Reply-To: <293718@nixpkgs.nixlore.dev>
References: <293718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293718#issuecomment-1987366071
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you had a reason to put it there, please let me know.

I think the reason was that the `pg8000` adapter is doing thing differently than the other adapters. `pg8000` is imported (https://github.com/nackjicholson/aiosql/blob/10.1/aiosql/adapters/pg8000.py#L6), thus the placement in `propagatedBuildInputs`.
