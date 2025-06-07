From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cpython: 3.13.3 -> 3.13.4; 3.12.10 -> 3.12.11; 3.11.12 -> 3.11.13; 3.10.17 -> 3.10.18
Date: Sat, 07 Jun 2025 23:06:44 +0000
Message-ID: <413987.c2953194671@nixpkgs.nixlore.dev>
In-Reply-To: <413987@nixpkgs.nixlore.dev>
References: <413987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413987#issuecomment-2953194671
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-413987-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-413987-to-staging-25.05
git switch --create backport-413987-to-staging-25.05
git cherry-pick -x c83cbd4c6f226c7c4d5cc0c98cefafec75c4478f 8cbadfa068534bdd8238eea362d2bf0b1d46b7e8 3fffba538ec482f41a33164d5ad33833974b7b07 05ed4c65947bc25844699e5cf7f2d0f9b285220c ec29d1e9a678a2ab17ac342d6c22c9b56614f713
```
