From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alterware-launcher: do not vendor openssl
Date: Fri, 27 Jun 2025 09:11:11 +0000
Message-ID: <420473.c3012296775@nixpkgs.nixlore.dev>
In-Reply-To: <420473@nixpkgs.nixlore.dev>
References: <420473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420473#issuecomment-3012296775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420473-to-release-25.05 origin/release-25.05
cd .worktree/backport-420473-to-release-25.05
git switch --create backport-420473-to-release-25.05
git cherry-pick -x 0fd1f1e8783ebf97059f0f8727350b86dd0f357e
```
