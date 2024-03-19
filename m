From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.1.0 -> 7.2.0, signal-desktop-beta: v7.2.0-beta.1 -> v7.3.0-beta.1
Date: Tue, 19 Mar 2024 22:54:56 +0000
Message-ID: <294155.c2008299066@nixpkgs.nixlore.dev>
In-Reply-To: <294155@nixpkgs.nixlore.dev>
References: <294155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294155#issuecomment-2008299066
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-294155-to-release-23.11 origin/release-23.11
cd .worktree/backport-294155-to-release-23.11
git switch --create backport-294155-to-release-23.11
git cherry-pick -x eaad9423f5ae77bbb29d1ca0be0ba444050cd588
```
