From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.10.4 -> 0.10.6
Date: Tue, 11 Feb 2025 06:02:10 +0000
Message-ID: <380763.c2649876180@nixpkgs.nixlore.dev>
In-Reply-To: <380763@nixpkgs.nixlore.dev>
References: <380763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380763#issuecomment-2649876180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380763-to-release-24.11 origin/release-24.11
cd .worktree/backport-380763-to-release-24.11
git switch --create backport-380763-to-release-24.11
git cherry-pick -x 4758c02fc271af4cac017752cbcc7da8d8ee0184
```
