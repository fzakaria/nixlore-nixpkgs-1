From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-128-unwrapped: 128.8.0esr -> 128.8.1esr
Date: Fri, 28 Mar 2025 23:19:52 +0000
Message-ID: <394111.c2762822400@nixpkgs.nixlore.dev>
In-Reply-To: <394111@nixpkgs.nixlore.dev>
References: <394111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394111#issuecomment-2762822400
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394111-to-release-24.11 origin/release-24.11
cd .worktree/backport-394111-to-release-24.11
git switch --create backport-394111-to-release-24.11
git cherry-pick -x 9faa007f4150762472a76fe57e17cb7c6f6404b1
```
