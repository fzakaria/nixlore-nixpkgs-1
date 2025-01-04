From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turn-rs: 3.2.0 -> 3.3.2
Date: Sat, 04 Jan 2025 18:26:27 +0000
Message-ID: <370793.c2571375991@nixpkgs.nixlore.dev>
In-Reply-To: <370793@nixpkgs.nixlore.dev>
References: <370793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370793#issuecomment-2571375991
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370793-to-release-24.11 origin/release-24.11
cd .worktree/backport-370793-to-release-24.11
git switch --create backport-370793-to-release-24.11
git cherry-pick -x e3967be41119743b76d1ff234e2b8737ec2efd1b
```
