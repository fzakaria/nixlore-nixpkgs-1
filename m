From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: remove
Date: Thu, 13 Jun 2024 16:39:29 +0000
Message-ID: <318616.c2166190932@nixpkgs.nixlore.dev>
In-Reply-To: <318616@nixpkgs.nixlore.dev>
References: <318616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318616#issuecomment-2166190932
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-318616-to-release-23.11 origin/release-23.11
cd .worktree/backport-318616-to-release-23.11
git switch --create backport-318616-to-release-23.11
git cherry-pick -x 422b1fdfd0fc57fc5fdb5dfaa2c8e0f49ad78d88
```
