From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgroonga: 4.0.0 -> 4.0.1
Date: Tue, 25 Feb 2025 21:21:25 +0000
Message-ID: <385077.c2683321064@nixpkgs.nixlore.dev>
In-Reply-To: <385077@nixpkgs.nixlore.dev>
References: <385077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385077#issuecomment-2683321064
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-385077-to-release-24.11 origin/release-24.11
cd .worktree/backport-385077-to-release-24.11
git switch --create backport-385077-to-release-24.11
git cherry-pick -x e6489f690705b9cbe6cec5f36192dfc925266008
```
