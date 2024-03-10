From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GNOME 45 updates (2024-03-03)
Date: Sun, 10 Mar 2024 17:17:27 +0000
Message-ID: <292921.c1987299765@nixpkgs.nixlore.dev>
In-Reply-To: <292921@nixpkgs.nixlore.dev>
References: <292921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292921#issuecomment-1987299765
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-292921-to-release-23.11 origin/release-23.11
cd .worktree/backport-292921-to-release-23.11
git switch --create backport-292921-to-release-23.11
git cherry-pick -x 4e932c8506cd4392e9f166377bc1e366be389512 e5580538b9bd2040f6c8d9990b006eb035760a3b 801fc46bbd4825379178c43b09e6de1ca27dffc9
```
