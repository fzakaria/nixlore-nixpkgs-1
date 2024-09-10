From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_24,git: mark vulnerable
Date: Tue, 10 Sep 2024 11:46:31 +0000
Message-ID: <340885.c2340439054@nixpkgs.nixlore.dev>
In-Reply-To: <340885@nixpkgs.nixlore.dev>
References: <340885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340885#issuecomment-2340439054
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340885-to-release-24.05 origin/release-24.05
cd .worktree/backport-340885-to-release-24.05
git switch --create backport-340885-to-release-24.05
git cherry-pick -x 4eee59973aedfc0a710b5d356ad600a8a5ae0864 757e0a34b78e7f1c0b440ee1e7af2b388a52bd1c
```
