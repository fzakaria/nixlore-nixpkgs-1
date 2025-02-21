From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: 0.9.3 -> 0.9.4
Date: Fri, 21 Feb 2025 06:18:06 +0000
Message-ID: <383841.c2673573821@nixpkgs.nixlore.dev>
In-Reply-To: <383841@nixpkgs.nixlore.dev>
References: <383841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383841#issuecomment-2673573821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383841-to-release-24.11 origin/release-24.11
cd .worktree/backport-383841-to-release-24.11
git switch --create backport-383841-to-release-24.11
git cherry-pick -x e8dd8f96aaf4a763d3a45c1dffd5d01aecc05708
```
