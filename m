From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: fix s3 storage
Date: Tue, 23 Apr 2024 01:36:17 +0000
Message-ID: <302567.c2071250897@nixpkgs.nixlore.dev>
In-Reply-To: <302567@nixpkgs.nixlore.dev>
References: <302567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302567#issuecomment-2071250897
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-302567-to-release-23.11 origin/release-23.11
cd .worktree/backport-302567-to-release-23.11
git switch --create backport-302567-to-release-23.11
git cherry-pick -x cee7cdae093ab25f01e37f9f6e6854279141a260
```
