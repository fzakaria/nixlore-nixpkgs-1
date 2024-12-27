From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.20.13 -> 0.20.14
Date: Fri, 27 Dec 2024 15:15:34 +0000
Message-ID: <368277.c2563791923@nixpkgs.nixlore.dev>
In-Reply-To: <368277@nixpkgs.nixlore.dev>
References: <368277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368277#issuecomment-2563791923
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368277-to-release-24.11 origin/release-24.11
cd .worktree/backport-368277-to-release-24.11
git switch --create backport-368277-to-release-24.11
git cherry-pick -x 352c0b9cd97d6d705f213fab3cdb363e5bcfdd3b
```
