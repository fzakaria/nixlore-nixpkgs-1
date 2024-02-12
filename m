From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.integration_openai: init at 1.2.0; nextcloudPackages: update
Date: Mon, 12 Feb 2024 22:13:29 +0000
Message-ID: <287749.c1939682502@nixpkgs.nixlore.dev>
In-Reply-To: <287749@nixpkgs.nixlore.dev>
References: <287749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287749#issuecomment-1939682502
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-287749-to-release-23.11 origin/release-23.11
cd .worktree/backport-287749-to-release-23.11
git switch --create backport-287749-to-release-23.11
git cherry-pick -x 15eed1f719ab63134e668fb4ec5900b82d3fc177
```
