From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Sat, 11 Jan 2025 15:40:55 +0000
Message-ID: <367757.c2585306503@nixpkgs.nixlore.dev>
In-Reply-To: <367757@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#issuecomment-2585306503
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367757-to-release-24.11 origin/release-24.11
cd .worktree/backport-367757-to-release-24.11
git switch --create backport-367757-to-release-24.11
git cherry-pick -x 603733851b49b83987db01cc20a3a126af10209f dd7d5339f7ef4901f7b92b944dc80ebc6ba49550
```
