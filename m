From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.pure: 4.11.0 -> 4.11.3
Date: Tue, 10 Jun 2025 02:35:43 +0000
Message-ID: <415358.c2957515229@nixpkgs.nixlore.dev>
In-Reply-To: <415358@nixpkgs.nixlore.dev>
References: <415358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415358#issuecomment-2957515229
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415358-to-release-25.05 origin/release-25.05
cd .worktree/backport-415358-to-release-25.05
git switch --create backport-415358-to-release-25.05
git cherry-pick -x d5c077f4d22144e7ef5bd27ab4ece0161104f7c5
```
