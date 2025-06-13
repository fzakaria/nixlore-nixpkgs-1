From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.6.1 -> 5.6.2
Date: Fri, 13 Jun 2025 17:14:44 +0000
Message-ID: <414838.c2971003097@nixpkgs.nixlore.dev>
In-Reply-To: <414838@nixpkgs.nixlore.dev>
References: <414838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414838#issuecomment-2971003097
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414838-to-release-24.11 origin/release-24.11
cd .worktree/backport-414838-to-release-24.11
git switch --create backport-414838-to-release-24.11
git cherry-pick -x 8c4f36a2d8ee05b7c58fc63945d82fcf914bb0e4
```
