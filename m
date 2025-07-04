From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: change convention on Go version changes
Date: Fri, 04 Jul 2025 15:43:15 +0000
Message-ID: <422144.c3036736026@nixpkgs.nixlore.dev>
In-Reply-To: <422144@nixpkgs.nixlore.dev>
References: <422144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422144#issuecomment-3036736026
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422144-to-release-25.05 origin/release-25.05
cd .worktree/backport-422144-to-release-25.05
git switch --create backport-422144-to-release-25.05
git cherry-pick -x dd4e9bdc17dd9fd88815008f36348099dd6c3dd1
```
