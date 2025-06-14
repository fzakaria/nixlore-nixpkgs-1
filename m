From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313: 3.13.4 -> 3.13.5
Date: Sat, 14 Jun 2025 02:36:34 +0000
Message-ID: <416039.c2972146858@nixpkgs.nixlore.dev>
In-Reply-To: <416039@nixpkgs.nixlore.dev>
References: <416039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416039#issuecomment-2972146858
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-416039-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-416039-to-staging-25.05
git switch --create backport-416039-to-staging-25.05
git cherry-pick -x 70b32c168d054a88348bdcafe22e717745c0b77d
```
