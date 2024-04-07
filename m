From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Electron updates 2024-04-03
Date: Sun, 07 Apr 2024 18:26:35 +0000
Message-ID: <301327.c2041554720@nixpkgs.nixlore.dev>
In-Reply-To: <301327@nixpkgs.nixlore.dev>
References: <301327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301327#issuecomment-2041554720
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301327-to-release-23.11 origin/release-23.11
cd .worktree/backport-301327-to-release-23.11
git switch --create backport-301327-to-release-23.11
git cherry-pick -x 1d60d40090c0cb3dec422748fb253a250ca0b6b4 0094669280e85d441632149e27b99e026c0e711d 8d033851ecf72d869511f847a79ef81bafff3b14 322d7199715f9417f89d711ba3950ec924561c35 c42fcfe2a36ab33463d93801397b3fd88fd4e0f6 71f521cfff13ae15a0337696bfba13b4d9fd76f5
```
