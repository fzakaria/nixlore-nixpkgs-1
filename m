From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pptpd: 1.4.0 -> 1.5.0
Date: Tue, 08 Jul 2025 14:01:45 +0000
Message-ID: <415375.c3049094743@nixpkgs.nixlore.dev>
In-Reply-To: <415375@nixpkgs.nixlore.dev>
References: <415375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415375#issuecomment-3049094743
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415375-to-release-25.05 origin/release-25.05
cd .worktree/backport-415375-to-release-25.05
git switch --create backport-415375-to-release-25.05
git cherry-pick -x e696a74c54385c3926a65b316f9784bbe45b80d0
```
