From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpdocumentor: switch to buildComposerProject2
Date: Fri, 10 Jan 2025 21:31:54 +0000
Message-ID: <368328.c2584303102@nixpkgs.nixlore.dev>
In-Reply-To: <368328@nixpkgs.nixlore.dev>
References: <368328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368328#issuecomment-2584303102
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368328-to-release-24.11 origin/release-24.11
cd .worktree/backport-368328-to-release-24.11
git switch --create backport-368328-to-release-24.11
git cherry-pick -x bfd6e434306958fd5fabc5e6b215bdce4b3c9f29
```
