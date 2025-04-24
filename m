From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 17.10.4 -> 17.11.1
Date: Thu, 24 Apr 2025 09:19:30 +0000
Message-ID: <399105.c2826937699@nixpkgs.nixlore.dev>
In-Reply-To: <399105@nixpkgs.nixlore.dev>
References: <399105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399105#issuecomment-2826937699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399105-to-release-24.11 origin/release-24.11
cd .worktree/backport-399105-to-release-24.11
git switch --create backport-399105-to-release-24.11
git cherry-pick -x f80e8ba5d4b8863faaace9d70b51b6e12e4ffcd6 295bb10f93c1325361c62839c57957aa8d9eeeef 91afa81d15260b29a34e806b1cf657ba1fca6d44
```
