From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xonsh: 0.14.4 -> 0.15.1, set dontWrapPythonPrograms
Date: Tue, 12 Mar 2024 20:59:17 +0000
Message-ID: <294328.c1992573853@nixpkgs.nixlore.dev>
In-Reply-To: <294328@nixpkgs.nixlore.dev>
References: <294328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294328#issuecomment-1992573853
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-294328-to-release-23.11 origin/release-23.11
cd .worktree/backport-294328-to-release-23.11
git switch --create backport-294328-to-release-23.11
git cherry-pick -x b6403710df19244480866612437f434601491311 4747d9fddcd08152a15edc729fcf4698dcbcf1d1
```
