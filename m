From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-lighthouse: 12.6.0 -> 12.7.0
Date: Mon, 30 Jun 2025 20:11:18 +0000
Message-ID: <420757.c3020550043@nixpkgs.nixlore.dev>
In-Reply-To: <420757@nixpkgs.nixlore.dev>
References: <420757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420757#issuecomment-3020550043
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420757-to-release-25.05 origin/release-25.05
cd .worktree/backport-420757-to-release-25.05
git switch --create backport-420757-to-release-25.05
git cherry-pick -x a984d0b38318871311b02f5068c8c76e5b6e77d3
```
