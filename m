From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 104.1 -> 105.1
Date: Tue, 24 Jun 2025 03:34:17 +0000
Message-ID: <415706.c2998680915@nixpkgs.nixlore.dev>
In-Reply-To: <415706@nixpkgs.nixlore.dev>
References: <415706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415706#issuecomment-2998680915
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415706-to-release-25.05 origin/release-25.05
cd .worktree/backport-415706-to-release-25.05
git switch --create backport-415706-to-release-25.05
git cherry-pick -x c70bbdc00e23199d0e35121f97befcb55d343b51
```
