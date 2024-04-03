From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch: 2.12.0 -> 2.13.0
Date: Wed, 03 Apr 2024 08:45:45 +0000
Message-ID: <301122.c2033940403@nixpkgs.nixlore.dev>
In-Reply-To: <301122@nixpkgs.nixlore.dev>
References: <301122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301122#issuecomment-2033940403
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301122-to-release-23.11 origin/release-23.11
cd .worktree/backport-301122-to-release-23.11
git switch --create backport-301122-to-release-23.11
git cherry-pick -x bb2278e4a0955e17066c76c98fe64541904591c5
```
