From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: 2.9.33 -> 2.9.35
Date: Mon, 22 Jul 2024 09:26:47 +0000
Message-ID: <326661.c2242501267@nixpkgs.nixlore.dev>
In-Reply-To: <326661@nixpkgs.nixlore.dev>
References: <326661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326661#issuecomment-2242501267
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326661-to-release-24.05 origin/release-24.05
cd .worktree/backport-326661-to-release-24.05
git switch --create backport-326661-to-release-24.05
git cherry-pick -x 4742394e5aaca73aa3abd94d6583afc1fa09cae8
```
