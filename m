From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.django_5: 5.0rc1 -> 5.0
Date: Tue, 05 Dec 2023 12:46:49 +0000
Message-ID: <272181.c1840727835@nixpkgs.nixlore.dev>
In-Reply-To: <272181@nixpkgs.nixlore.dev>
References: <272181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272181#issuecomment-1840727835
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272181-to-release-23.11 origin/release-23.11
cd .worktree/backport-272181-to-release-23.11
git switch --create backport-272181-to-release-23.11
git cherry-pick -x 765db197af59a2c12e20625a2061eb9619d694da
```
