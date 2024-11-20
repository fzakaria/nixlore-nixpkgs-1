From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fetch src from git instead of using release tarball, {ungoogled-,}chromium,chromedriver: 130.0.6723.116 -> 131.0.6778.69/85
Date: Wed, 20 Nov 2024 21:48:01 +0000
Message-ID: <357371.c2489606813@nixpkgs.nixlore.dev>
In-Reply-To: <357371@nixpkgs.nixlore.dev>
References: <357371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357371#issuecomment-2489606813
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-357371-to-release-24.05 origin/release-24.05
cd .worktree/backport-357371-to-release-24.05
git switch --create backport-357371-to-release-24.05
git cherry-pick -x ebb40bd5c29f08765e6ed94d00a889e09a9e30de 8dd2f1add978a4747a5962f2874b8ad20f86b01c 875ae81fe547a7296f8386f977852d04186e975d 54d69a3c7942dac4a7b41725b9f71b1ab143dc9c eaa1bb9980eb6444076fce1470c568001c3b4f1f
```
