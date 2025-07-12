From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i-pi: 3.1.5 -> 3.1.5.1
Date: Sat, 12 Jul 2025 15:04:14 +0000
Message-ID: <420943.c3065642515@nixpkgs.nixlore.dev>
In-Reply-To: <420943@nixpkgs.nixlore.dev>
References: <420943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420943#issuecomment-3065642515
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420943-to-release-25.05 origin/release-25.05
cd .worktree/backport-420943-to-release-25.05
git switch --create backport-420943-to-release-25.05
git cherry-pick -x f7bd0e6034fa4a03286e2b239503d8d9df480749
```
