From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mackerel-agent: fix pkgs
Date: Sun, 24 Nov 2024 11:33:01 +0000
Message-ID: <358476.c2495952936@nixpkgs.nixlore.dev>
In-Reply-To: <358476@nixpkgs.nixlore.dev>
References: <358476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358476#issuecomment-2495952936
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358476-to-release-24.11 origin/release-24.11
cd .worktree/backport-358476-to-release-24.11
git switch --create backport-358476-to-release-24.11
git cherry-pick -x ae94b60d543bd178e2a5aeb8eed030d2d1fd6ce6
```
