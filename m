From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpromhttp: drop
Date: Tue, 17 Jun 2025 03:08:12 +0000
Message-ID: <417072.c2978778105@nixpkgs.nixlore.dev>
In-Reply-To: <417072@nixpkgs.nixlore.dev>
References: <417072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417072#issuecomment-2978778105
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417072-to-release-25.05 origin/release-25.05
cd .worktree/backport-417072-to-release-25.05
git switch --create backport-417072-to-release-25.05
git cherry-pick -x c191e958f2b40808b82d48be76c422c0bd864106
```
