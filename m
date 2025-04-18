From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.4.4 -> 1.4.5
Date: Fri, 18 Apr 2025 19:48:34 +0000
Message-ID: <399757.c2816098180@nixpkgs.nixlore.dev>
In-Reply-To: <399757@nixpkgs.nixlore.dev>
References: <399757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399757#issuecomment-2816098180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399757-to-release-24.11 origin/release-24.11
cd .worktree/backport-399757-to-release-24.11
git switch --create backport-399757-to-release-24.11
git cherry-pick -x ccf2dc8d824a4b5bc385311564874f23953d5180
```
