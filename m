From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.20.2 -> 0.20.3
Date: Wed, 27 Mar 2024 08:58:33 +0000
Message-ID: <299090.c2022247714@nixpkgs.nixlore.dev>
In-Reply-To: <299090@nixpkgs.nixlore.dev>
References: <299090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299090#issuecomment-2022247714
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-299090-to-release-23.11 origin/release-23.11
cd .worktree/backport-299090-to-release-23.11
git switch --create backport-299090-to-release-23.11
git cherry-pick -x 5906a7b23af2de226b4216b6cf510b4260032cd5
```
