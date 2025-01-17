From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Fri, 17 Jan 2025 01:24:43 +0000
Message-ID: <327052.c2597240209@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2597240209
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-327052-to-release-24.11 origin/release-24.11
cd .worktree/backport-327052-to-release-24.11
git switch --create backport-327052-to-release-24.11
git cherry-pick -x 2cb20cbfc26056e46a86bc72742c4d63332a7834 5a15eeca82b9c33772380699b4d4e50203783bde ef1388f5283f7ed759d8b2859ca24f2d56c2c759 fc7bc1d7ccde12e4e89b82eac63137f33100c59c 2ad2eedce2138d3cbff95c1db32d5881221304ad 9d557ee2d49a44e134110b333ddf6088f3b7b933 3af07aa4d35df5029509c353220b6801867c882d df9943568857ce91906c76a17c5d7d440376d1ad c556717c444259c8305c182ea6f93ea7b9251dd0
```
