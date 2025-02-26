From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.victoriametrics-logs-datasource: init at 0.14.3
Date: Wed, 26 Feb 2025 11:54:53 +0000
Message-ID: <376400.c2684747646@nixpkgs.nixlore.dev>
In-Reply-To: <376400@nixpkgs.nixlore.dev>
References: <376400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376400#issuecomment-2684747646
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376400-to-release-24.11 origin/release-24.11
cd .worktree/backport-376400-to-release-24.11
git switch --create backport-376400-to-release-24.11
git cherry-pick -x b6ed862e65772fab57f460f5670a518b5bae0ef5
```
