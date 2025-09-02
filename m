From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-player: 0.20.5 -> 0.20.6
Date: Tue, 02 Sep 2025 15:19:22 +0000
Message-ID: <421731.c3245791012@nixpkgs.nixlore.dev>
In-Reply-To: <421731@nixpkgs.nixlore.dev>
References: <421731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421731#issuecomment-3245791012
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421731-to-release-25.05 origin/release-25.05
cd .worktree/backport-421731-to-release-25.05
git switch --create backport-421731-to-release-25.05
git cherry-pick -x 652525fb8a49bfcdc63efc5ead50989d0ce62adb
```
