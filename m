From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 136.0.3 -> 137.0; 128.8.1esr -> 128.9.0esr
Date: Tue, 01 Apr 2025 23:20:55 +0000
Message-ID: <395210.c2770892123@nixpkgs.nixlore.dev>
In-Reply-To: <395210@nixpkgs.nixlore.dev>
References: <395210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395210#issuecomment-2770892123
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395210-to-release-24.11 origin/release-24.11
cd .worktree/backport-395210-to-release-24.11
git switch --create backport-395210-to-release-24.11
git cherry-pick -x 1543d8cfc3c4edd6cd94c7271fee6914d76ed9ac 157c5db5b32b46e3e5224f28b676643dd0591331 b5f04a27760aa22bf5c3e1c6926d96c3f3e599b8
```
