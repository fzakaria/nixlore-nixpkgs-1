From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: update to v2.14.1
Date: Sun, 27 Apr 2025 01:43:33 +0000
Message-ID: <397714.c2832867553@nixpkgs.nixlore.dev>
In-Reply-To: <397714@nixpkgs.nixlore.dev>
References: <397714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397714#issuecomment-2832867553
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397714-to-release-24.11 origin/release-24.11
cd .worktree/backport-397714-to-release-24.11
git switch --create backport-397714-to-release-24.11
git cherry-pick -x cb19a0b8ebb1b7b819beee0d370b2744088e09c3
```
