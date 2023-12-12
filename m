From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-21 -> 7.1.1-23
Date: Tue, 12 Dec 2023 16:26:24 +0000
Message-ID: <273281.c1852380544@nixpkgs.nixlore.dev>
In-Reply-To: <273281@nixpkgs.nixlore.dev>
References: <273281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273281#issuecomment-1852380544
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-273281-to-release-23.05 origin/release-23.05
cd .worktree/backport-273281-to-release-23.05
git switch --create backport-273281-to-release-23.05
git cherry-pick -x 48fd74ccdf9e83eca9e8e40d26b6726cd5323731
```
