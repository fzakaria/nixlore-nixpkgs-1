From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbake-language-server: 0.0.6 -> 0.0.7, python310Packages.oelint-parser: 2.12.3 -> 2.13.3
Date: Tue, 02 Jan 2024 13:29:37 +0000
Message-ID: <278144.c1874027882@nixpkgs.nixlore.dev>
In-Reply-To: <278144@nixpkgs.nixlore.dev>
References: <278144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278144#issuecomment-1874027882
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-278144-to-release-23.11 origin/release-23.11
cd .worktree/backport-278144-to-release-23.11
git switch --create backport-278144-to-release-23.11
git cherry-pick -x 3664b7b8cb618ca790e19349b0b1bc8ada486708 c42cd5e32c1c87d29b4d7c16feef8b7bc7c08cef
```
