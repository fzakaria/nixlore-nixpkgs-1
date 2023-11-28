From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: 6.0.416 -> 6.0.417, dotnet-sdk_7: 7.0.403 -> 7.0.404, dotnet-sdk_8: 8.0.100-rc.2.23502.2 -> 8.0.100
Date: Tue, 28 Nov 2023 10:54:44 +0000
Message-ID: <267617.c1829577775@nixpkgs.nixlore.dev>
In-Reply-To: <267617@nixpkgs.nixlore.dev>
References: <267617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267617#issuecomment-1829577775
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-267617-to-release-23.05 origin/release-23.05
cd .worktree/backport-267617-to-release-23.05
git switch --create backport-267617-to-release-23.05
git cherry-pick -x 6202a4001c686db8081d2246324c5cd1d6603913 67fd986747e574c664928087153302fc8d77482f 7538921747fe331b50c2d5890cc3c07a7e1f065a aa7e324b9168c1b2e15698d6e53d22f4f98634f1
```
