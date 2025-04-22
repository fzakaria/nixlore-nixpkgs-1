From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: 2.1.1 -> 2.2.0
Date: Tue, 22 Apr 2025 10:01:54 +0000
Message-ID: <388158.c2820818351@nixpkgs.nixlore.dev>
In-Reply-To: <388158@nixpkgs.nixlore.dev>
References: <388158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388158#issuecomment-2820818351
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388158-to-release-24.11 origin/release-24.11
cd .worktree/backport-388158-to-release-24.11
git switch --create backport-388158-to-release-24.11
git cherry-pick -x abaf87fa18d29b8c402801f85b1295562afec8bf
```
