From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 135.0.1 -> 136.0; 128.7.0esr -> 128.8.0esr
Date: Tue, 04 Mar 2025 21:00:41 +0000
Message-ID: <386854.c2698893131@nixpkgs.nixlore.dev>
In-Reply-To: <386854@nixpkgs.nixlore.dev>
References: <386854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386854#issuecomment-2698893131
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-386854-to-release-24.11 origin/release-24.11
cd .worktree/backport-386854-to-release-24.11
git switch --create backport-386854-to-release-24.11
git cherry-pick -x e1a870dbedf26e358f70530bcbd53a2761bdb41f 8645a5b39b3bb32e8291ab669ae6ae19bd2c5e6a ef01b05b9eb6c3dcc167670bb483aa79ecd6ca61
```
