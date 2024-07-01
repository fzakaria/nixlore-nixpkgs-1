From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix SSH in initrd
Date: Mon, 01 Jul 2024 15:43:21 +0000
Message-ID: <323796.c2200493396@nixpkgs.nixlore.dev>
In-Reply-To: <323796@nixpkgs.nixlore.dev>
References: <323796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323796#issuecomment-2200493396
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-323796-to-release-23.11 origin/release-23.11
cd .worktree/backport-323796-to-release-23.11
git switch --create backport-323796-to-release-23.11
git cherry-pick -x 79d81166713174e8e49df67f866cf1123c86b8ec d1e0f30cb2b0f4fd69b81ea189ea9fa035d8711c
```
