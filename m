From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-140-unwrapped: init at 140.0esr
Date: Wed, 25 Jun 2025 21:03:43 +0000
Message-ID: <419981.c3006142663@nixpkgs.nixlore.dev>
In-Reply-To: <419981@nixpkgs.nixlore.dev>
References: <419981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419981#issuecomment-3006142663
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419981-to-release-25.05 origin/release-25.05
cd .worktree/backport-419981-to-release-25.05
git switch --create backport-419981-to-release-25.05
git cherry-pick -x b2bc7903f2a6e2a238e74ef72de62cf6b9662f39
```
