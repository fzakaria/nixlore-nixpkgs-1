From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton9-26 -> GE-Proton9-27
Date: Tue, 01 Apr 2025 17:40:59 +0000
Message-ID: <395181.c2770223362@nixpkgs.nixlore.dev>
In-Reply-To: <395181@nixpkgs.nixlore.dev>
References: <395181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395181#issuecomment-2770223362
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395181-to-release-24.11 origin/release-24.11
cd .worktree/backport-395181-to-release-24.11
git switch --create backport-395181-to-release-24.11
git cherry-pick -x c92c1efa465497446d090134c6c8441c5fb9c4b2
```
