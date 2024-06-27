From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-public-api: 0.35.1 -> 0.36.0
Date: Thu, 27 Jun 2024 10:52:18 +0000
Message-ID: <322581.c2194375736@nixpkgs.nixlore.dev>
In-Reply-To: <322581@nixpkgs.nixlore.dev>
References: <322581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322581#issuecomment-2194375736
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322581-to-release-24.05 origin/release-24.05
cd .worktree/backport-322581-to-release-24.05
git switch --create backport-322581-to-release-24.05
git cherry-pick -x e562b7ad270b5ce428951970dc812d0af8fb8b77
```
