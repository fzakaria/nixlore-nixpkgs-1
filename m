From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: use callPackages where inheriting packages
Date: Mon, 18 Mar 2024 22:42:50 +0000
Message-ID: <282015.c2005176580@nixpkgs.nixlore.dev>
In-Reply-To: <282015@nixpkgs.nixlore.dev>
References: <282015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282015#issuecomment-2005176580
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-282015-to-release-23.11 origin/release-23.11
cd .worktree/backport-282015-to-release-23.11
git switch --create backport-282015-to-release-23.11
git cherry-pick -x a276e8b09bf0eb21ff2f46cf8680edc16cc517c2
```
