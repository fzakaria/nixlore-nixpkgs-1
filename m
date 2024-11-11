From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.32.3 -> 1.32.4
Date: Mon, 11 Nov 2024 13:40:34 +0000
Message-ID: <355129.c2468207821@nixpkgs.nixlore.dev>
In-Reply-To: <355129@nixpkgs.nixlore.dev>
References: <355129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355129#issuecomment-2468207821
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-355129-to-release-24.05 origin/release-24.05
cd .worktree/backport-355129-to-release-24.05
git switch --create backport-355129-to-release-24.05
git cherry-pick -x 7d4246729b4466e8b8a7385815e711420c9f4b45
```
