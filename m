From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: 2.29pre20250409_e76bbe41 -> 2.30pre20250521_76a4d4c2
Date: Thu, 22 May 2025 15:50:41 +0000
Message-ID: <409591.c2901740998@nixpkgs.nixlore.dev>
In-Reply-To: <409591@nixpkgs.nixlore.dev>
References: <409591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409591#issuecomment-2901740998
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409591-to-release-25.05 origin/release-25.05
cd .worktree/backport-409591-to-release-25.05
git switch --create backport-409591-to-release-25.05
git cherry-pick -x 70582d29dc8c08176009ca75c3ef7bdf8ad974f2
```
