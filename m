From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ungoogled-chromium: 131.0.6778.69-1 -> 131.0.6778.85-1
Date: Thu, 21 Nov 2024 10:35:34 +0000
Message-ID: <357691.c2490749034@nixpkgs.nixlore.dev>
In-Reply-To: <357691@nixpkgs.nixlore.dev>
References: <357691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357691#issuecomment-2490749034
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-357691-to-release-24.05 origin/release-24.05
cd .worktree/backport-357691-to-release-24.05
git switch --create backport-357691-to-release-24.05
git cherry-pick -x 68d51619a279eea68df7a656a7276877412e6347 bd84f1c657c79169651f84f06d6aa4204c6ca59c
```
