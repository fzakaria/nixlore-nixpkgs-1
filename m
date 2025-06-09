From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.63.0 -> 2.63.1
Date: Mon, 09 Jun 2025 08:14:59 +0000
Message-ID: <414935.c2955032486@nixpkgs.nixlore.dev>
In-Reply-To: <414935@nixpkgs.nixlore.dev>
References: <414935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414935#issuecomment-2955032486
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414935-to-release-25.05 origin/release-25.05
cd .worktree/backport-414935-to-release-25.05
git switch --create backport-414935-to-release-25.05
git cherry-pick -x 5c695bad7863dfa391de5b72c77ced715913e456
```
