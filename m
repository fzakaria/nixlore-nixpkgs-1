From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Thunderbird: 133.0 -> 136.0; 128.7.1esr -> 128.8.0esr
Date: Tue, 11 Mar 2025 21:48:25 +0000
Message-ID: <388975.c2715780345@nixpkgs.nixlore.dev>
In-Reply-To: <388975@nixpkgs.nixlore.dev>
References: <388975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388975#issuecomment-2715780345
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388975-to-release-24.11 origin/release-24.11
cd .worktree/backport-388975-to-release-24.11
git switch --create backport-388975-to-release-24.11
git cherry-pick -x f8c225c771feeb4abf8d0f09fc6eb9eeb7ce0857 ae1677955849e980ec75126b95befd36737a50de
```
