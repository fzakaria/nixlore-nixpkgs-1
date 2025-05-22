From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: 2.29pre20250409_e76bbe41 -> 2.30pre20250521_76a4d4c2
Date: Thu, 22 May 2025 15:50:28 +0000
Message-ID: <409591.c2901740312@nixpkgs.nixlore.dev>
In-Reply-To: <409591@nixpkgs.nixlore.dev>
References: <409591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409591#issuecomment-2901740312
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-409591-to-release-24.11 origin/release-24.11
cd .worktree/backport-409591-to-release-24.11
git switch --create backport-409591-to-release-24.11
git cherry-pick -x 70582d29dc8c08176009ca75c3ef7bdf8ad974f2
```
