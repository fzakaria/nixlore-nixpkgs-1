From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit: 3.9.2 -> 3.9.4
Date: Wed, 01 May 2024 20:56:51 +0000
Message-ID: <308208.c2089128453@nixpkgs.nixlore.dev>
In-Reply-To: <308208@nixpkgs.nixlore.dev>
References: <308208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308208#issuecomment-2089128453
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-308208-to-release-23.11 origin/release-23.11
cd .worktree/backport-308208-to-release-23.11
git switch --create backport-308208-to-release-23.11
git cherry-pick -x d6078a0bcc6efd058f9b40cd681ada2d0c51d02d
```
