From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxpaint: add mainProgram and use finalAttrs
Date: Thu, 26 Sep 2024 20:19:02 +0000
Message-ID: <343734.c2377858141@nixpkgs.nixlore.dev>
In-Reply-To: <343734@nixpkgs.nixlore.dev>
References: <343734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343734#issuecomment-2377858141
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343734-to-release-24.05 origin/release-24.05
cd .worktree/backport-343734-to-release-24.05
git switch --create backport-343734-to-release-24.05
git cherry-pick -x b5b94409797cb27e9c01e87b5a04882376111d9a
```
