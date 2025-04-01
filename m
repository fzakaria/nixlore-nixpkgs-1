From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gungnir: 1.2.0 -> 1.3.1
Date: Tue, 01 Apr 2025 14:44:51 +0000
Message-ID: <395095.c2769622565@nixpkgs.nixlore.dev>
In-Reply-To: <395095@nixpkgs.nixlore.dev>
References: <395095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395095#issuecomment-2769622565
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395095-to-release-24.11 origin/release-24.11
cd .worktree/backport-395095-to-release-24.11
git switch --create backport-395095-to-release-24.11
git cherry-pick -x f7cc3801edf6796eb8fc7e68d3bae4031f946a0b
```
