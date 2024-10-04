From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheHttpdPackages.mod_jk: 1.2.49 -> 1.2.50
Date: Fri, 04 Oct 2024 20:27:23 +0000
Message-ID: <337216.c2394518887@nixpkgs.nixlore.dev>
In-Reply-To: <337216@nixpkgs.nixlore.dev>
References: <337216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337216#issuecomment-2394518887
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337216-to-release-24.05 origin/release-24.05
cd .worktree/backport-337216-to-release-24.05
git switch --create backport-337216-to-release-24.05
git cherry-pick -x dd663dbf624821e30f9a763ab9631e5d83fcf543 51b2714417a45f7682ae9aab354aec3cd53b34bb
```
