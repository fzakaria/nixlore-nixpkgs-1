From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Link to blog post on the file set library
Date: Tue, 28 Nov 2023 16:01:50 +0000
Message-ID: <270628.c1830155289@nixpkgs.nixlore.dev>
In-Reply-To: <270628@nixpkgs.nixlore.dev>
References: <270628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270628#issuecomment-1830155289
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-270628-to-release-23.11 origin/release-23.11
cd .worktree/backport-270628-to-release-23.11
git switch --create backport-270628-to-release-23.11
git cherry-pick -x ec54fee3b5c9d4ec0f635f6b63689742fc8b4bcc
```
