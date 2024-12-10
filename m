From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest-libre: fix build
Date: Tue, 10 Dec 2024 22:38:24 +0000
Message-ID: <359464.c2533100080@nixpkgs.nixlore.dev>
In-Reply-To: <359464@nixpkgs.nixlore.dev>
References: <359464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359464#issuecomment-2533100080
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-359464-to-release-24.05 origin/release-24.05
cd .worktree/backport-359464-to-release-24.05
git switch --create backport-359464-to-release-24.05
git cherry-pick -x 73710fe751768edda8f5736bfb97aa8766574c4c
```
