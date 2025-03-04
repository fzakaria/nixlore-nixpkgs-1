From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Tue, 04 Mar 2025 13:51:40 +0000
Message-ID: <370003.c2697671214@nixpkgs.nixlore.dev>
In-Reply-To: <370003@nixpkgs.nixlore.dev>
References: <370003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370003#issuecomment-2697671214
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370003-to-release-24.11 origin/release-24.11
cd .worktree/backport-370003-to-release-24.11
git switch --create backport-370003-to-release-24.11
git cherry-pick -x 29b42bd7310ff6a7f33bdd98944dfcf52fa7b0cc d784db18f2df77b415912a4eb4dc003ba3dafbf2 e0ac5194ab67c0b7230957d67ecdd6b3e64fadf6
```
