From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cie-middleware-linux: 1.5.0 -> 1.5.2
Date: Wed, 10 Apr 2024 09:09:18 +0000
Message-ID: <301234.c2046975621@nixpkgs.nixlore.dev>
In-Reply-To: <301234@nixpkgs.nixlore.dev>
References: <301234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301234#issuecomment-2046975621
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301234-to-release-23.11 origin/release-23.11
cd .worktree/backport-301234-to-release-23.11
git switch --create backport-301234-to-release-23.11
git cherry-pick -x 64b487bb36fea1ddbfadb63edb7e425803eece74
```
