From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] station: drop
Date: Mon, 16 Jun 2025 06:49:46 +0000
Message-ID: <417103.c2975305301@nixpkgs.nixlore.dev>
In-Reply-To: <417103@nixpkgs.nixlore.dev>
References: <417103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417103#issuecomment-2975305301
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417103-to-release-25.05 origin/release-25.05
cd .worktree/backport-417103-to-release-25.05
git switch --create backport-417103-to-release-25.05
git cherry-pick -x b96ba61ce130cdd621d8468c8e11cd021d63fb96
```
