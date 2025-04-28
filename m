From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ssm-agent: 3.3.1957.0 -> 3.3.2299.0
Date: Mon, 28 Apr 2025 11:30:10 +0000
Message-ID: <400156.c2834944133@nixpkgs.nixlore.dev>
In-Reply-To: <400156@nixpkgs.nixlore.dev>
References: <400156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400156#issuecomment-2834944133
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400156-to-release-24.11 origin/release-24.11
cd .worktree/backport-400156-to-release-24.11
git switch --create backport-400156-to-release-24.11
git cherry-pick -x 5fd58ccd1194379c09d24417f646bcba10643106
```
