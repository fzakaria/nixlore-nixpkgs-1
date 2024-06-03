From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode-unstable: 1.15.0+20240517gitf683c4f59 -> 1.15.0+20240603gitf830e6345, renode-dts2repl: 0-unstable-2024-05-29 -> 0-unstable-2024-05-31
Date: Mon, 03 Jun 2024 23:37:46 +0000
Message-ID: <316962.c2146302000@nixpkgs.nixlore.dev>
In-Reply-To: <316962@nixpkgs.nixlore.dev>
References: <316962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316962#issuecomment-2146302000
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-316962-to-release-24.05 origin/release-24.05
cd .worktree/backport-316962-to-release-24.05
git switch --create backport-316962-to-release-24.05
git cherry-pick -x 5a89767c33b163ebfe182aed5d111ff5318c515d 6659fa37f92c35974ef264a78816122032078229
```
