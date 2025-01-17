From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-rasdaemon-exporter: init at unstable-2023-03-15
Date: Fri, 17 Jan 2025 13:33:37 +0000
Message-ID: <366417.c2598379523@nixpkgs.nixlore.dev>
In-Reply-To: <366417@nixpkgs.nixlore.dev>
References: <366417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366417#issuecomment-2598379523
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366417-to-release-24.11 origin/release-24.11
cd .worktree/backport-366417-to-release-24.11
git switch --create backport-366417-to-release-24.11
git cherry-pick -x 1351f1f58740ac77c350a6d704b35272ce29da65 f6f1febc43645b48659111015e0fb322ddfb0ed5
```
