From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.*: 1.24.7 -> 1.24.10
Date: Sat, 14 Dec 2024 18:38:34 +0000
Message-ID: <365154.c2543306655@nixpkgs.nixlore.dev>
In-Reply-To: <365154@nixpkgs.nixlore.dev>
References: <365154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365154#issuecomment-2543306655
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-365154-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-365154-to-staging-24.05
git switch --create backport-365154-to-staging-24.05
git cherry-pick -x 5af5812fd49d93e1bca04333dd1afb250a321eb6 38f521dc42da45a1131493834b3f9bd6cf11ef7f
```
