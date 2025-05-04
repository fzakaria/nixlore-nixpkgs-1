From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-6_1: init at 6.1.8
Date: Sun, 04 May 2025 18:23:19 +0000
Message-ID: <358783.c2849350649@nixpkgs.nixlore.dev>
In-Reply-To: <358783@nixpkgs.nixlore.dev>
References: <358783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358783#issuecomment-2849350649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358783-to-release-24.11 origin/release-24.11
cd .worktree/backport-358783-to-release-24.11
git switch --create backport-358783-to-release-24.11
git cherry-pick -x ad312d303cbb318730cbf5bc1339285d059bc253
```
