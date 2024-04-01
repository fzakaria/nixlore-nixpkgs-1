From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.21.7-0 -> 1.21.8-0
Date: Mon, 01 Apr 2024 10:02:09 +0000
Message-ID: <298502.c2029514543@nixpkgs.nixlore.dev>
In-Reply-To: <298502@nixpkgs.nixlore.dev>
References: <298502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298502#issuecomment-2029514543
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-298502-to-release-23.11 origin/release-23.11
cd .worktree/backport-298502-to-release-23.11
git switch --create backport-298502-to-release-23.11
git cherry-pick -x 26e5b1cbebf40f79afbb0182f026d800fbefa4d5
```
