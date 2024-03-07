From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.0.0 -> 7.1.1, -beta: 7.0.0-beta.2 -> 7.2.0-beta.1
Date: Thu, 07 Mar 2024 18:59:53 +0000
Message-ID: <293952.c1984227456@nixpkgs.nixlore.dev>
In-Reply-To: <293952@nixpkgs.nixlore.dev>
References: <293952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293952#issuecomment-1984227456
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-293952-to-release-23.11 origin/release-23.11
cd .worktree/backport-293952-to-release-23.11
git switch --create backport-293952-to-release-23.11
git cherry-pick -x 4b878ee7f2638b178fc0dfa87dcc5970ef345631
```
