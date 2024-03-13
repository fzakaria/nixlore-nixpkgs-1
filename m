From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 5.0.2 -> 5.0.3
Date: Wed, 13 Mar 2024 13:45:09 +0000
Message-ID: <295404.c1994442347@nixpkgs.nixlore.dev>
In-Reply-To: <295404@nixpkgs.nixlore.dev>
References: <295404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295404#issuecomment-1994442347
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-295404-to-release-23.11 origin/release-23.11
cd .worktree/backport-295404-to-release-23.11
git switch --create backport-295404-to-release-23.11
git cherry-pick -x 09030d1d3317c7b6ca896bcc608bc2f12406bec5
```
