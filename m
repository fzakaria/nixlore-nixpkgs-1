From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: 5.0.23 -> 5.1.1
Date: Thu, 16 Oct 2025 09:42:56 +0000
Message-ID: <407204.c3410053780@nixpkgs.nixlore.dev>
In-Reply-To: <407204@nixpkgs.nixlore.dev>
References: <407204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407204#issuecomment-3410053780
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-407204-to-release-25.05 origin/release-25.05
cd .worktree/backport-407204-to-release-25.05
git switch --create backport-407204-to-release-25.05
git cherry-pick -x bc403f58170d361f89aee057eaac9b69579f3fe0
```
