From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Postgres updates
Date: Sat, 10 Aug 2024 05:28:05 +0000
Message-ID: <333461.c2279391171@nixpkgs.nixlore.dev>
In-Reply-To: <333461@nixpkgs.nixlore.dev>
References: <333461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333461#issuecomment-2279391171
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-333461-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-333461-to-staging-24.05
git switch --create backport-333461-to-staging-24.05
git cherry-pick -x 84a940056470c81cf80777ea87ee408ecfe48cb1 e9fbb584eaba9bf296f45ee80d6b6d084ce2564c 592b5577edf1545e59e8fba7f9785a0fcc8e99c1 47ed51b9598738225295a6e1a1b07dfa4605ce42 632c9dd1c1876c311547ba4feea2cf7b90c57406
```
