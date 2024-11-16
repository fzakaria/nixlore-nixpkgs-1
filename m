From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 3.0.2 -> 3.0.3
Date: Sat, 16 Nov 2024 09:59:18 +0000
Message-ID: <355906.c2480499753@nixpkgs.nixlore.dev>
In-Reply-To: <355906@nixpkgs.nixlore.dev>
References: <355906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355906#issuecomment-2480499753
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-355906-to-release-24.05 origin/release-24.05
cd .worktree/backport-355906-to-release-24.05
git switch --create backport-355906-to-release-24.05
git cherry-pick -x 15bacd2dd91a4b062d99d2920d0c354b55d6ac46
```
