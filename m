From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opentofu: 1.6.2 -> 1.7.0
Date: Thu, 02 May 2024 17:57:00 +0000
Message-ID: <295941.c2091176022@nixpkgs.nixlore.dev>
In-Reply-To: <295941@nixpkgs.nixlore.dev>
References: <295941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295941#issuecomment-2091176022
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-295941-to-release-23.11 origin/release-23.11
cd .worktree/backport-295941-to-release-23.11
git switch --create backport-295941-to-release-23.11
git cherry-pick -x 25a4a18d8676fbb51b671cb75b893d2d37ce6a09 5105b4bcbc68e42357ae01796af15ad00c1768fd aadbdc7d48913fe887fbadeb374203e463457f7d 252f8d3423479b53dda86716b78a089188dfd925
```
