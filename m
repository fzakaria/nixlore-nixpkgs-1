From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 8.2.25 -> 8.2.26, 8.1.30 -> 8.1.31, 8.3.13 -> 8.3.14
Date: Sun, 24 Nov 2024 19:10:20 +0000
Message-ID: <358600.c2496178702@nixpkgs.nixlore.dev>
In-Reply-To: <358600@nixpkgs.nixlore.dev>
References: <358600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358600#issuecomment-2496178702
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-358600-to-release-24.05 origin/release-24.05
cd .worktree/backport-358600-to-release-24.05
git switch --create backport-358600-to-release-24.05
git cherry-pick -x c9ac44d1f1a304a6e671d6be82d06dff6ae328c3 6f6d0f283887fc8bcc466473e9d9bdc4997715cb 211a54292cfd75b7a893152fff7344fe300cd86b
```
