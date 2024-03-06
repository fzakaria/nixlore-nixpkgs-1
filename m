From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_22: 1.22.0 -> 1.22.1
Date: Wed, 06 Mar 2024 05:25:48 +0000
Message-ID: <293580.c1980112908@nixpkgs.nixlore.dev>
In-Reply-To: <293580@nixpkgs.nixlore.dev>
References: <293580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293580#issuecomment-1980112908
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-293580-to-release-23.11 origin/release-23.11
cd .worktree/backport-293580-to-release-23.11
git switch --create backport-293580-to-release-23.11
git cherry-pick -x 33c109bd29ec9e6b948dd25c8897875f7296a402
```
