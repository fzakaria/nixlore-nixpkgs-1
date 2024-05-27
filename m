From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldb: allow to be used as vscode extension again
Date: Mon, 27 May 2024 19:39:29 +0000
Message-ID: <278597.c2133977244@nixpkgs.nixlore.dev>
In-Reply-To: <278597@nixpkgs.nixlore.dev>
References: <278597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278597#issuecomment-2133977244
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-278597-to-release-23.11 origin/release-23.11
cd .worktree/backport-278597-to-release-23.11
git switch --create backport-278597-to-release-23.11
git cherry-pick -x 8741644b3fdd477ebbe06b41eb92db224afad02a 01ed48773cae383534aee759ea730191a82469ab
```
