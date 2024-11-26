From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: 2.4.5 -> 2.4.8
Date: Tue, 26 Nov 2024 17:27:21 +0000
Message-ID: <358985.c2501538341@nixpkgs.nixlore.dev>
In-Reply-To: <358985@nixpkgs.nixlore.dev>
References: <358985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358985#issuecomment-2501538341
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358985-to-release-24.11 origin/release-24.11
cd .worktree/backport-358985-to-release-24.11
git switch --create backport-358985-to-release-24.11
git cherry-pick -x d12dfaf2d755afdd3612aab8d7354ad528f18322
```
