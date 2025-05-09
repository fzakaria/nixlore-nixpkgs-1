From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-128-unwrapped: 128.9.2esr -> 128.10.0esr
Date: Fri, 09 May 2025 07:41:49 +0000
Message-ID: <405400.c2865495881@nixpkgs.nixlore.dev>
In-Reply-To: <405400@nixpkgs.nixlore.dev>
References: <405400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405400#issuecomment-2865495881
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-405400-to-release-24.11 origin/release-24.11
cd .worktree/backport-405400-to-release-24.11
git switch --create backport-405400-to-release-24.11
git cherry-pick -x 87c270109c93bb6a1694d877a8e6415464646c25
```
