From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox: 133.0.3 -> 134.0; 128.5.2esr -> 128.6.0esr
Date: Tue, 07 Jan 2025 15:55:48 +0000
Message-ID: <371577.c2575644009@nixpkgs.nixlore.dev>
In-Reply-To: <371577@nixpkgs.nixlore.dev>
References: <371577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371577#issuecomment-2575644009
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371577-to-release-24.11 origin/release-24.11
cd .worktree/backport-371577-to-release-24.11
git switch --create backport-371577-to-release-24.11
git cherry-pick -x 0a5a1828de91ae1090e1e0eef783b7a933fc961f d962c3599758a9d9800da54f6a20e7a21037190c e40b0a5732962db5bb15d79b45a052e20d179017 0b2c6188e588505b9f2c6d9ced70df38b44ae649 fee3a7e80b7227b6c7962b975cc4b49f6c6a8deb
```
