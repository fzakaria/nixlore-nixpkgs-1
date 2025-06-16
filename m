From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.19.0 -> 0.19.1
Date: Mon, 16 Jun 2025 11:47:04 +0000
Message-ID: <417128.c2976239785@nixpkgs.nixlore.dev>
In-Reply-To: <417128@nixpkgs.nixlore.dev>
References: <417128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417128#issuecomment-2976239785
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417128-to-release-25.05 origin/release-25.05
cd .worktree/backport-417128-to-release-25.05
git switch --create backport-417128-to-release-25.05
git cherry-pick -x aa40f75860c63bfd779b84a73f78001197e2bf9d
```
