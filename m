From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.7.3 -> 0.7.4
Date: Sun, 29 Dec 2024 15:57:46 +0000
Message-ID: <367446.c2564766534@nixpkgs.nixlore.dev>
In-Reply-To: <367446@nixpkgs.nixlore.dev>
References: <367446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367446#issuecomment-2564766534
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-367446-to-release-24.05 origin/release-24.05
cd .worktree/backport-367446-to-release-24.05
git switch --create backport-367446-to-release-24.05
git cherry-pick -x ad10a09e5a782212423e929986d533d7a0a5c707 70952477bf555847126f3e0bfe7027eaaf19f813
```
