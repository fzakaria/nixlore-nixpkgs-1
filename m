From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypcap: drop
Date: Fri, 27 Jun 2025 13:34:57 +0000
Message-ID: <417945.c3013114917@nixpkgs.nixlore.dev>
In-Reply-To: <417945@nixpkgs.nixlore.dev>
References: <417945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417945#issuecomment-3013114917
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417945-to-release-25.05 origin/release-25.05
cd .worktree/backport-417945-to-release-25.05
git switch --create backport-417945-to-release-25.05
git cherry-pick -x 870c0b72faeb3436e6b772974dcd7835a17956d8
```
