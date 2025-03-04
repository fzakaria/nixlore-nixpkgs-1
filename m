From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: 1.29.2.4915 -> 1.30.2.4939
Date: Tue, 04 Mar 2025 13:52:19 +0000
Message-ID: <377156.c2697674842@nixpkgs.nixlore.dev>
In-Reply-To: <377156@nixpkgs.nixlore.dev>
References: <377156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377156#issuecomment-2697674842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377156-to-release-24.11 origin/release-24.11
cd .worktree/backport-377156-to-release-24.11
git switch --create backport-377156-to-release-24.11
git cherry-pick -x 67ead92f4a53625a8afbead0107a6139c4f668b6
```
