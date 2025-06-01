From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] workflows/manual-nixos: run on stable branches
Date: Sun, 01 Jun 2025 10:40:02 +0000
Message-ID: <412901.c2927002908@nixpkgs.nixlore.dev>
In-Reply-To: <412901@nixpkgs.nixlore.dev>
References: <412901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412901#issuecomment-2927002908
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412901-to-release-24.11 origin/release-24.11
cd .worktree/backport-412901-to-release-24.11
git switch --create backport-412901-to-release-24.11
git cherry-pick -x e1553ec891ad8f2a0bf6152f94d1a2bfcbf8b162
```
