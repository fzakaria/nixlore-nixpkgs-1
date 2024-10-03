From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious-router: 1.1 -> 1.2 and add an update script
Date: Thu, 03 Oct 2024 17:36:42 +0000
Message-ID: <345852.c2391965750@nixpkgs.nixlore.dev>
In-Reply-To: <345852@nixpkgs.nixlore.dev>
References: <345852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345852#issuecomment-2391965750
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345852-to-release-24.05 origin/release-24.05
cd .worktree/backport-345852-to-release-24.05
git switch --create backport-345852-to-release-24.05
git cherry-pick -x 9e050daa933c95c6bd699651f9bbf7ccbd17bc9d 5cafb0d3d933c143227852b0c3be27e04236745d 94c6a192b61da2d18d35b74c396dcd188fc7393c
```
