From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: 6.7.0 -> 6.7.1
Date: Tue, 21 May 2024 13:57:22 +0000
Message-ID: <313360.c2122702654@nixpkgs.nixlore.dev>
In-Reply-To: <313360@nixpkgs.nixlore.dev>
References: <313360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313360#issuecomment-2122702654
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-313360-to-release-23.11 origin/release-23.11
cd .worktree/backport-313360-to-release-23.11
git switch --create backport-313360-to-release-23.11
git cherry-pick -x 47da0aee5616a063015f10ea593688646f2377e4 7c348f0ab6647b33996810747cf665413b351460
```
