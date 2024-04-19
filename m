From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-utils: allow hash to be used in mktplcRef
Date: Fri, 19 Apr 2024 10:29:22 +0000
Message-ID: <301936.c2066287804@nixpkgs.nixlore.dev>
In-Reply-To: <301936@nixpkgs.nixlore.dev>
References: <301936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301936#issuecomment-2066287804
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301936-to-release-23.11 origin/release-23.11
cd .worktree/backport-301936-to-release-23.11
git switch --create backport-301936-to-release-23.11
git cherry-pick -x d9d0e40aeb44274d9a6faa44d5aceb49a31ad9bc 710ddf0ba9f0099822d904570c730a7b0337eb27
```
