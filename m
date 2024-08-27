From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ssm-agent: 3.3.551.0 -> 3.3.808.0
Date: Tue, 27 Aug 2024 20:24:00 +0000
Message-ID: <337705.c2313443192@nixpkgs.nixlore.dev>
In-Reply-To: <337705@nixpkgs.nixlore.dev>
References: <337705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337705#issuecomment-2313443192
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337705-to-release-24.05 origin/release-24.05
cd .worktree/backport-337705-to-release-24.05
git switch --create backport-337705-to-release-24.05
git cherry-pick -x 4992478d6e8c9a5ad45eae6223c843804d7ef0ad
```
