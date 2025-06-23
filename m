From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcsh: 2.0.8 -> 2.0.10
Date: Mon, 23 Jun 2025 16:17:28 +0000
Message-ID: <417075.c2997097532@nixpkgs.nixlore.dev>
In-Reply-To: <417075@nixpkgs.nixlore.dev>
References: <417075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417075#issuecomment-2997097532
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417075-to-release-25.05 origin/release-25.05
cd .worktree/backport-417075-to-release-25.05
git switch --create backport-417075-to-release-25.05
git cherry-pick -x 2d808017a795d48ce668acf68cb75b0d192c8df7 c249aba29ec883896c21821ebaef26123bc0ae23
```
