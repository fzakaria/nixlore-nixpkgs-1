From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: 1.29.6+k3s2 -> 1.29.7+k3s1
Date: Fri, 16 Aug 2024 11:46:24 +0000
Message-ID: <334637.c2293359318@nixpkgs.nixlore.dev>
In-Reply-To: <334637@nixpkgs.nixlore.dev>
References: <334637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334637#issuecomment-2293359318
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334637-to-release-24.05 origin/release-24.05
cd .worktree/backport-334637-to-release-24.05
git switch --create backport-334637-to-release-24.05
git cherry-pick -x 1a091813f9672481df733caaef9e231486fbc67f
```
