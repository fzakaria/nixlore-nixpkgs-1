From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: 330 -> 331
Date: Mon, 30 Dec 2024 00:15:35 +0000
Message-ID: <368886.c2564877715@nixpkgs.nixlore.dev>
In-Reply-To: <368886@nixpkgs.nixlore.dev>
References: <368886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368886#issuecomment-2564877715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368886-to-release-24.11 origin/release-24.11
cd .worktree/backport-368886-to-release-24.11
git switch --create backport-368886-to-release-24.11
git cherry-pick -x b06a23a6148f79c5fdf806655319472f7313b9c4 44812cdb98d87f011caaad847cca46f071a74c59 af9751f3fcdca851d822f5ca0c8a725fe98d4cb7
```
