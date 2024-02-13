From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dayon: 13.0.0 -> 13.0.1
Date: Tue, 13 Feb 2024 11:17:53 +0000
Message-ID: <287265.c1941267171@nixpkgs.nixlore.dev>
In-Reply-To: <287265@nixpkgs.nixlore.dev>
References: <287265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287265#issuecomment-1941267171
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-287265-to-release-23.11 origin/release-23.11
cd .worktree/backport-287265-to-release-23.11
git switch --create backport-287265-to-release-23.11
git cherry-pick -x 92a656a6895e8e50f4934a8c01e4d69ab2aa469c
```
