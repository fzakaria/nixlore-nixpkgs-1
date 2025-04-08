From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-128-unwrapped: 128.8.1esr -> 128.9.1esr
Date: Tue, 08 Apr 2025 10:23:04 +0000
Message-ID: <396884.c2785962610@nixpkgs.nixlore.dev>
In-Reply-To: <396884@nixpkgs.nixlore.dev>
References: <396884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396884#issuecomment-2785962610
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-396884-to-release-24.11 origin/release-24.11
cd .worktree/backport-396884-to-release-24.11
git switch --create backport-396884-to-release-24.11
git cherry-pick -x 5b2b4870d9103a72e0ccbe624b46b3d956a3dc98
```
