From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Fri, 05 Jan 2024 14:55:27 +0000
Message-ID: <274180.c1878804744@nixpkgs.nixlore.dev>
In-Reply-To: <274180@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#issuecomment-1878804744
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-274180-to-release-23.11 origin/release-23.11
cd .worktree/backport-274180-to-release-23.11
git switch --create backport-274180-to-release-23.11
git cherry-pick -x 733f8a37c55459505cbdc7d8ef8e4aeeede004a6
```
