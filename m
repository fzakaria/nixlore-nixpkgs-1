From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud31: init at 31.0.0
Date: Sat, 01 Mar 2025 12:48:15 +0000
Message-ID: <385060.c2692188505@nixpkgs.nixlore.dev>
In-Reply-To: <385060@nixpkgs.nixlore.dev>
References: <385060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385060#issuecomment-2692188505
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-385060-to-release-24.11 origin/release-24.11
cd .worktree/backport-385060-to-release-24.11
git switch --create backport-385060-to-release-24.11
git cherry-pick -x dfe1187fea7766e6787609664913e7ab31878173 be4fd8fdf2c6c4a50b5ed06e25ea089c4d3e487a aa125ff8a131b6062f0ff252dcf43f4bd10c73b4
```
