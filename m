From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: various updates
Date: Fri, 15 Nov 2024 03:59:30 +0000
Message-ID: <355721.c2477904811@nixpkgs.nixlore.dev>
In-Reply-To: <355721@nixpkgs.nixlore.dev>
References: <355721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355721#issuecomment-2477904811
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-355721-to-release-24.05 origin/release-24.05
cd .worktree/backport-355721-to-release-24.05
git switch --create backport-355721-to-release-24.05
git cherry-pick -x 69b07f5afee6309d224679ed6d9b4c968c8c26ad
```
