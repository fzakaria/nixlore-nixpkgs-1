From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd-rs: 1.4.0 -> 1.5.0
Date: Sat, 01 Mar 2025 07:51:47 +0000
Message-ID: <385818.c2692046280@nixpkgs.nixlore.dev>
In-Reply-To: <385818@nixpkgs.nixlore.dev>
References: <385818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385818#issuecomment-2692046280
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-385818-to-release-24.11 origin/release-24.11
cd .worktree/backport-385818-to-release-24.11
git switch --create backport-385818-to-release-24.11
git cherry-pick -x bab68266959577575206aff4bc93b4ec43397d5d
```
