From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: fix playback for proxied video streaming
Date: Mon, 02 Dec 2024 12:28:52 +0000
Message-ID: <360926.c2511407763@nixpkgs.nixlore.dev>
In-Reply-To: <360926@nixpkgs.nixlore.dev>
References: <360926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360926#issuecomment-2511407763
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360926-to-release-24.11 origin/release-24.11
cd .worktree/backport-360926-to-release-24.11
git switch --create backport-360926-to-release-24.11
git cherry-pick -x 0cc514472fac619bf4634e99963a474ab628847a
```
