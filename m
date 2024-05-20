From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-unwrapped: 115.10.2 -> 115.11.0
Date: Mon, 20 May 2024 17:56:24 +0000
Message-ID: <313055.c2120930211@nixpkgs.nixlore.dev>
In-Reply-To: <313055@nixpkgs.nixlore.dev>
References: <313055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313055#issuecomment-2120930211
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-313055-to-release-23.11 origin/release-23.11
cd .worktree/backport-313055-to-release-23.11
git switch --create backport-313055-to-release-23.11
git cherry-pick -x ba213c00399889fc76a3323206d81da55c84a14e
```
