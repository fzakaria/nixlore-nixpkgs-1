From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Fri, 12 Apr 2024 21:13:40 +0000
Message-ID: <300343.c2052540323@nixpkgs.nixlore.dev>
In-Reply-To: <300343@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#issuecomment-2052540323
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-300343-to-release-23.11 origin/release-23.11
cd .worktree/backport-300343-to-release-23.11
git switch --create backport-300343-to-release-23.11
git cherry-pick -x 855667eadc206242c1bfe5e379243193dceca1f2 d598b5d88da2fc8cfaa839a05986dd5990acd043 f8b9215e9fe939497143ba2cfc9ad0ab8e26a6d8
```
