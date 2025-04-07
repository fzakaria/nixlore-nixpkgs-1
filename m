From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomerium-cli: 0.29.0 -> 0.29.1
Date: Mon, 07 Apr 2025 01:00:32 +0000
Message-ID: <396691.c2781786960@nixpkgs.nixlore.dev>
In-Reply-To: <396691@nixpkgs.nixlore.dev>
References: <396691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396691#issuecomment-2781786960
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-396691-to-release-24.11 origin/release-24.11
cd .worktree/backport-396691-to-release-24.11
git switch --create backport-396691-to-release-24.11
git cherry-pick -x 5fd319819c9accaaff7a2ecd7eb584f4256cecf6
```
