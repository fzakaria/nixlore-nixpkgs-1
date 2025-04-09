From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-http-server: 0.6.10 -> 0.6.12
Date: Wed, 09 Apr 2025 18:43:39 +0000
Message-ID: <395694.c2790630718@nixpkgs.nixlore.dev>
In-Reply-To: <395694@nixpkgs.nixlore.dev>
References: <395694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395694#issuecomment-2790630718
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395694-to-release-24.11 origin/release-24.11
cd .worktree/backport-395694-to-release-24.11
git switch --create backport-395694-to-release-24.11
git cherry-pick -x 21a7ab062636576644c7a96cb9e33f69b9abd9df
```
