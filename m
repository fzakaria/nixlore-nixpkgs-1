From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc: 1.27.5 -> 1.27.6
Date: Wed, 04 Sep 2024 23:50:10 +0000
Message-ID: <339420.c2330337163@nixpkgs.nixlore.dev>
In-Reply-To: <339420@nixpkgs.nixlore.dev>
References: <339420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339420#issuecomment-2330337163
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339420-to-release-24.05 origin/release-24.05
cd .worktree/backport-339420-to-release-24.05
git switch --create backport-339420-to-release-24.05
git cherry-pick -x a38f7453db48d21c0929dc2fe3835f6718006dc0
```
