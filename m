From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: 0.3.12 -> 0.3.14
Date: Tue, 03 Jun 2025 13:11:16 +0000
Message-ID: <412456.c2935166337@nixpkgs.nixlore.dev>
In-Reply-To: <412456@nixpkgs.nixlore.dev>
References: <412456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412456#issuecomment-2935166337
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412456-to-release-24.11 origin/release-24.11
cd .worktree/backport-412456-to-release-24.11
git switch --create backport-412456-to-release-24.11
git cherry-pick -x 6962d391678eba678a1e196280d48be9ea880fab
```
