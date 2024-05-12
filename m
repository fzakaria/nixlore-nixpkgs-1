From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: fix app icon
Date: Sun, 12 May 2024 18:57:25 +0000
Message-ID: <310587.c2106344195@nixpkgs.nixlore.dev>
In-Reply-To: <310587@nixpkgs.nixlore.dev>
References: <310587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310587#issuecomment-2106344195
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-310587-to-release-23.11 origin/release-23.11
cd .worktree/backport-310587-to-release-23.11
git switch --create backport-310587-to-release-23.11
git cherry-pick -x e71c3df635afa096cbc2f6d1cb49545c809ecc8f af0b24c83863cca062edd2657539642d0a952011
```
