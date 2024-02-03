From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs: opentelemetry-api: 1.21.0 -> 1.22.0, opentelemetry-instrumentation: 1.16.0 -> 0.43b0 (sic), opentelemetry-instrumentation-flask: init at 0.43b0
Date: Sat, 03 Feb 2024 13:22:24 +0000
Message-ID: <282349.c1925320350@nixpkgs.nixlore.dev>
In-Reply-To: <282349@nixpkgs.nixlore.dev>
References: <282349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282349#issuecomment-1925320350
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-282349-to-release-23.11 origin/release-23.11
cd .worktree/backport-282349-to-release-23.11
git switch --create backport-282349-to-release-23.11
git cherry-pick -x d0d38247f01c2d0d6f4d8ab46401ead9a658de37 c913a0bc0da401762630277afe845ff2cf8289a3 c91c1276ba311ae16407c153ca3808ecd6fa931c f88ea9b9191df85e9f32ba57a5a497bdca191190
```
