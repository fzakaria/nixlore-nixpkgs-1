From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k9s: 0.50.5 -> 0.50.6
Date: Wed, 02 Jul 2025 12:07:49 +0000
Message-ID: <408543.c3027629659@nixpkgs.nixlore.dev>
In-Reply-To: <408543@nixpkgs.nixlore.dev>
References: <408543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408543#issuecomment-3027629659
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-408543-to-release-25.05 origin/release-25.05
cd .worktree/backport-408543-to-release-25.05
git switch --create backport-408543-to-release-25.05
git cherry-pick -x 182d5e4fbcb40bc14145246d633fde170a96c526 6186ef38a017e7ffca0502ec254bb41aade70661
```
