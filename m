From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: 3.12.5 -> 3.12.6; python311: 3.11.9 -> 3.11.10
Date: Sun, 08 Sep 2024 00:22:57 +0000
Message-ID: <340252.c2336492445@nixpkgs.nixlore.dev>
In-Reply-To: <340252@nixpkgs.nixlore.dev>
References: <340252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340252#issuecomment-2336492445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-340252-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-340252-to-staging-24.05
git switch --create backport-340252-to-staging-24.05
git cherry-pick -x 9550eb8922a4ff28fcdc14b32bd28553d050dd8c a161af2daadfd38583ee45ed4b200ca21617fb74
```
