From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: 2.16.0 -> 2.16.1
Date: Thu, 13 Mar 2025 22:40:31 +0000
Message-ID: <389466.c2722837223@nixpkgs.nixlore.dev>
In-Reply-To: <389466@nixpkgs.nixlore.dev>
References: <389466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389466#issuecomment-2722837223
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389466-to-release-24.11 origin/release-24.11
cd .worktree/backport-389466-to-release-24.11
git switch --create backport-389466-to-release-24.11
git cherry-pick -x bb0fe5a9bbfb081e3360bf4459a15175cbf8b920
```
