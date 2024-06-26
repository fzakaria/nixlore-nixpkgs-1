From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: apply patch removing the usage of polyfill.io in the templates
Date: Wed, 26 Jun 2024 21:13:36 +0000
Message-ID: <322743.c2192636776@nixpkgs.nixlore.dev>
In-Reply-To: <322743@nixpkgs.nixlore.dev>
References: <322743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322743#issuecomment-2192636776
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-322743-to-release-23.11 origin/release-23.11
cd .worktree/backport-322743-to-release-23.11
git switch --create backport-322743-to-release-23.11
git cherry-pick -x 08c21134cdf4852f251a71bac0b859f9e3237ba2
```
