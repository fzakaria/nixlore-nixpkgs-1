From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] web-eid-app: 2.5.0 -> 2.6.0
Date: Wed, 09 Oct 2024 05:16:20 +0000
Message-ID: <347370.c2401334985@nixpkgs.nixlore.dev>
In-Reply-To: <347370@nixpkgs.nixlore.dev>
References: <347370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347370#issuecomment-2401334985
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347370-to-release-24.05 origin/release-24.05
cd .worktree/backport-347370-to-release-24.05
git switch --create backport-347370-to-release-24.05
git cherry-pick -x a58161a1348952bca727f31db5401f05afd75d54
```
