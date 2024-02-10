From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: 3.0.11 -> 3.0.12
Date: Sat, 10 Feb 2024 21:14:49 +0000
Message-ID: <285170.c1937162074@nixpkgs.nixlore.dev>
In-Reply-To: <285170@nixpkgs.nixlore.dev>
References: <285170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285170#issuecomment-1937162074
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285170-to-release-23.11 origin/release-23.11
cd .worktree/backport-285170-to-release-23.11
git switch --create backport-285170-to-release-23.11
git cherry-pick -x 3e79150fc453990225b311a349a938da7b0b6722
```
