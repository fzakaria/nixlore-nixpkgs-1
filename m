From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: stop using meta.homepage in fetcher
Date: Tue, 26 Dec 2023 13:44:02 +0000
Message-ID: <276530.c1869556574@nixpkgs.nixlore.dev>
In-Reply-To: <276530@nixpkgs.nixlore.dev>
References: <276530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276530#issuecomment-1869556574
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-276530-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-276530-to-staging-23.11
git switch --create backport-276530-to-staging-23.11
git cherry-pick -x 257a21a56b57dcd26bde0fce72442451a29dc055
```
