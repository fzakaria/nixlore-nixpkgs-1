From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 3.3.0 -> 3.4.0
Date: Fri, 13 Jun 2025 16:48:56 +0000
Message-ID: <416457.c2970949864@nixpkgs.nixlore.dev>
In-Reply-To: <416457@nixpkgs.nixlore.dev>
References: <416457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416457#issuecomment-2970949864
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416457-to-release-25.05 origin/release-25.05
cd .worktree/backport-416457-to-release-25.05
git switch --create backport-416457-to-release-25.05
git cherry-pick -x 4a6f52de4dfdddd867e6cc47d6e69007aa044e2f
```
