From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.5 -> 0.2.6
Date: Sun, 01 Jun 2025 12:04:11 +0000
Message-ID: <410399.c2927115279@nixpkgs.nixlore.dev>
In-Reply-To: <410399@nixpkgs.nixlore.dev>
References: <410399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410399#issuecomment-2927115279
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-410399-to-release-24.11 origin/release-24.11
cd .worktree/backport-410399-to-release-24.11
git switch --create backport-410399-to-release-24.11
git cherry-pick -x cc59786aeb63a54a67ff0cf72f8ad6969d222055
```
