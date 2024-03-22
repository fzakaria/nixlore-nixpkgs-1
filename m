From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.14.17 -> 0.14.18
Date: Fri, 22 Mar 2024 08:22:57 +0000
Message-ID: <297703.c2014594520@nixpkgs.nixlore.dev>
In-Reply-To: <297703@nixpkgs.nixlore.dev>
References: <297703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297703#issuecomment-2014594520
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-297703-to-release-23.11 origin/release-23.11
cd .worktree/backport-297703-to-release-23.11
git switch --create backport-297703-to-release-23.11
git cherry-pick -x 8eeefb6de1700c96fa753387a4f06b4b96d5bbd1
```
