From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpdocumentor: update and fix hash
Date: Sat, 11 Jan 2025 17:20:37 +0000
Message-ID: <372987.c2585347946@nixpkgs.nixlore.dev>
In-Reply-To: <372987@nixpkgs.nixlore.dev>
References: <372987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372987#issuecomment-2585347946
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372987-to-release-24.11 origin/release-24.11
cd .worktree/backport-372987-to-release-24.11
git switch --create backport-372987-to-release-24.11
git cherry-pick -x 83de55619abae02470fb06d54006dc549056baba
```
