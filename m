From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: 8.5.1 -> 8.5.2
Date: Sat, 20 Jan 2024 08:11:55 +0000
Message-ID: <282115.c1901920077@nixpkgs.nixlore.dev>
In-Reply-To: <282115@nixpkgs.nixlore.dev>
References: <282115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282115#issuecomment-1901920077
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-282115-to-release-23.11 origin/release-23.11
cd .worktree/backport-282115-to-release-23.11
git switch --create backport-282115-to-release-23.11
git cherry-pick -x 005cec53888a87e9479a50d339fc374edddc0c4c
```
