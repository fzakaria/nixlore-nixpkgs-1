From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {electron-source.electron_37,electron_37-bin,electron-chromedriver_37}: init at 37.1.0
Date: Mon, 30 Jun 2025 09:32:20 +0000
Message-ID: <420250.c3018455916@nixpkgs.nixlore.dev>
In-Reply-To: <420250@nixpkgs.nixlore.dev>
References: <420250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420250#issuecomment-3018455916
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420250-to-release-25.05 origin/release-25.05
cd .worktree/backport-420250-to-release-25.05
git switch --create backport-420250-to-release-25.05
git cherry-pick -x c8dd817b958789540bec06033a519eee00e87438 dae2283583ee83f2dd1aa1d6b3154c459aee7457 a36c45a4c396c56f17eb1b0509cfec30e672d8cd
```
