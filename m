From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: 1.8.6 -> 1.8.7
Date: Fri, 06 Dec 2024 09:59:05 +0000
Message-ID: <362110.c2522706748@nixpkgs.nixlore.dev>
In-Reply-To: <362110@nixpkgs.nixlore.dev>
References: <362110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362110#issuecomment-2522706748
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362110-to-release-24.11 origin/release-24.11
cd .worktree/backport-362110-to-release-24.11
git switch --create backport-362110-to-release-24.11
git cherry-pick -x 4ae5e6518e133ba5a6e14d321f6fd1ab9e5a57bb
```
