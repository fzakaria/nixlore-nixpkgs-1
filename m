From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: fix stale label date sorting
Date: Wed, 25 Jun 2025 07:55:25 +0000
Message-ID: <419814.c3003757030@nixpkgs.nixlore.dev>
In-Reply-To: <419814@nixpkgs.nixlore.dev>
References: <419814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419814#issuecomment-3003757030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419814-to-release-24.11 origin/release-24.11
cd .worktree/backport-419814-to-release-24.11
git switch --create backport-419814-to-release-24.11
git cherry-pick -x c9257371dc8bc0a2f1e2c65997d2cc4a5ad7996e
```
