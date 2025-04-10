From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: 0.3.94 -> 0.3.99
Date: Thu, 10 Apr 2025 14:11:25 +0000
Message-ID: <397308.c2793535305@nixpkgs.nixlore.dev>
In-Reply-To: <397308@nixpkgs.nixlore.dev>
References: <397308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397308#issuecomment-2793535305
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397308-to-release-24.11 origin/release-24.11
cd .worktree/backport-397308-to-release-24.11
git switch --create backport-397308-to-release-24.11
git cherry-pick -x 7df412e59e7ecd8f4ed9eeaed997191cc8aa4f52
```
