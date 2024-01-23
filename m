From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-notify_push: 0.6.6 -> 0.6.7
Date: Tue, 23 Jan 2024 20:36:36 +0000
Message-ID: <281647.c1906877327@nixpkgs.nixlore.dev>
In-Reply-To: <281647@nixpkgs.nixlore.dev>
References: <281647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281647#issuecomment-1906877327
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281647-to-release-23.11 origin/release-23.11
cd .worktree/backport-281647-to-release-23.11
git switch --create backport-281647-to-release-23.11
git cherry-pick -x 4a1ef0af5bc52f06fb9cfb9ed325afe071408b64 3823b98cb5e610fcf16a1ed18addd935c7bff5fe
```
