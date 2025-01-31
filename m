From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankama-launcher: 3.12.30 -> 3.12.31
Date: Fri, 31 Jan 2025 08:13:23 +0000
Message-ID: <378220.c2626579394@nixpkgs.nixlore.dev>
In-Reply-To: <378220@nixpkgs.nixlore.dev>
References: <378220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378220#issuecomment-2626579394
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378220-to-release-24.11 origin/release-24.11
cd .worktree/backport-378220-to-release-24.11
git switch --create backport-378220-to-release-24.11
git cherry-pick -x 3bd87e94b67cda9394a8818206ced5f64e43dfec
```
