From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: 0.48.8 -> 0.48.9
Date: Tue, 22 Apr 2025 01:05:34 +0000
Message-ID: <400632.c2819805480@nixpkgs.nixlore.dev>
In-Reply-To: <400632@nixpkgs.nixlore.dev>
References: <400632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400632#issuecomment-2819805480
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400632-to-release-24.11 origin/release-24.11
cd .worktree/backport-400632-to-release-24.11
git switch --create backport-400632-to-release-24.11
git cherry-pick -x 4e4fa923ede296494e642c000990463e7cef0d0e 5dc7db81cd9f5aeb6ed4f8104f6ff20a9fa413a0
```
