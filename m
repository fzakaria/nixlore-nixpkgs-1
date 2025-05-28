From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mdformat: 0.7.19 -> 0.7.22 and mdformat-admon: 2.0.6 -> 2.1.1
Date: Wed, 28 May 2025 16:54:31 +0000
Message-ID: <397406.c2917007449@nixpkgs.nixlore.dev>
In-Reply-To: <397406@nixpkgs.nixlore.dev>
References: <397406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397406#issuecomment-2917007449
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-397406-to-release-25.05 origin/release-25.05
cd .worktree/backport-397406-to-release-25.05
git switch --create backport-397406-to-release-25.05
git cherry-pick -x 58a9d9106dcba255e1aa2d8b894cdf904990145f 1b98165bc0f8b2562f8a4dbdb1d64e7fc05d87ae e41854bfe7cd430ca957016e553c098c54b19ba5 6f19f18b964d0d6a73c313011f3f8acb0b4e0d9a
```
