From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-source.electron_34: init at 34.3.2, fix update script
Date: Wed, 12 Mar 2025 11:11:11 +0000
Message-ID: <388232.c2717508192@nixpkgs.nixlore.dev>
In-Reply-To: <388232@nixpkgs.nixlore.dev>
References: <388232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388232#issuecomment-2717508192
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388232-to-release-24.11 origin/release-24.11
cd .worktree/backport-388232-to-release-24.11
git switch --create backport-388232-to-release-24.11
git cherry-pick -x a4aecad9ce9f0835ab48767642911575761e91ee 11cf45ff4578b2c3cae7fccbc4a1712a6dfc4863
```
