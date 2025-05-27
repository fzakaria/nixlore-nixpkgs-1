From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-q-cli: 1.10.0 -> 1.10.1
Date: Tue, 27 May 2025 11:46:09 +0000
Message-ID: <410970.c2912212050@nixpkgs.nixlore.dev>
In-Reply-To: <410970@nixpkgs.nixlore.dev>
References: <410970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410970#issuecomment-2912212050
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-410970-to-release-24.11 origin/release-24.11
cd .worktree/backport-410970-to-release-24.11
git switch --create backport-410970-to-release-24.11
git cherry-pick -x f9046d182eae78fe5cc69b18c84578dd5a1ae623
```
