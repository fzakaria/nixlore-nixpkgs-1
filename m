From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.2.0 -> 24.3.0
Date: Wed, 25 Jun 2025 07:04:11 +0000
Message-ID: <419714.c3003612217@nixpkgs.nixlore.dev>
In-Reply-To: <419714@nixpkgs.nixlore.dev>
References: <419714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419714#issuecomment-3003612217
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419714-to-release-25.05 origin/release-25.05
cd .worktree/backport-419714-to-release-25.05
git switch --create backport-419714-to-release-25.05
git cherry-pick -x cda781665a46903804971722ec010705be7d8591
```
