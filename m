From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: 28.0.11 -> 28.0.12, 29.0.8 -> 29.0.9, 30.0.1 -> 30.0.2
Date: Mon, 11 Nov 2024 14:05:31 +0000
Message-ID: <354314.c2468260336@nixpkgs.nixlore.dev>
In-Reply-To: <354314@nixpkgs.nixlore.dev>
References: <354314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354314#issuecomment-2468260336
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-354314-to-release-24.05 origin/release-24.05
cd .worktree/backport-354314-to-release-24.05
git switch --create backport-354314-to-release-24.05
git cherry-pick -x 86bce4eacfe6eadd7fce771cb8d68d7f50e4de34 1b3e684650619779fb06d0259a8d5d724199d049 eeed6404193897f90a17be00465e6a004a8830f9 fe896ca861eb2431863d25f9f8da7b4bd980c012 a8eba43f1103efeac998dcbd790cd921900d2053 19a8336a3a05e8cb4216abf404cec9b15bbeaf9c
```
