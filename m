From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.0 -> 1.2.1
Date: Wed, 04 Jun 2025 21:13:13 +0000
Message-ID: <414023.c2941496922@nixpkgs.nixlore.dev>
In-Reply-To: <414023@nixpkgs.nixlore.dev>
References: <414023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414023#issuecomment-2941496922
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414023-to-release-25.05 origin/release-25.05
cd .worktree/backport-414023-to-release-25.05
git switch --create backport-414023-to-release-25.05
git cherry-pick -x 6430162b6ac7c70badd9af9cbfecf5dc31b52eb3
```
