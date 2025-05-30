From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-128-unwrapped: 128.10.1esr -> 128.11.0esr
Date: Fri, 30 May 2025 09:14:57 +0000
Message-ID: <412256.c2921741622@nixpkgs.nixlore.dev>
In-Reply-To: <412256@nixpkgs.nixlore.dev>
References: <412256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412256#issuecomment-2921741622
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412256-to-release-24.11 origin/release-24.11
cd .worktree/backport-412256-to-release-24.11
git switch --create backport-412256-to-release-24.11
git cherry-pick -x 5cac806da667f87cb00f334e080bf8eb353af877
```
