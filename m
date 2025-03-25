From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorem: 1.4 -> 1.5
Date: Tue, 25 Mar 2025 02:28:33 +0000
Message-ID: <392612.c2749887970@nixpkgs.nixlore.dev>
In-Reply-To: <392612@nixpkgs.nixlore.dev>
References: <392612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392612#issuecomment-2749887970
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392612-to-release-24.11 origin/release-24.11
cd .worktree/backport-392612-to-release-24.11
git switch --create backport-392612-to-release-24.11
git cherry-pick -x f132731253ea7a3fbb8cf8e6c95f3260ec53e54b
```
