From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Sun, 16 Jun 2024 18:23:45 +0000
Message-ID: <319131.c2171799405@nixpkgs.nixlore.dev>
In-Reply-To: <319131@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#issuecomment-2171799405
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319131-to-release-24.05 origin/release-24.05
cd .worktree/backport-319131-to-release-24.05
git switch --create backport-319131-to-release-24.05
git cherry-pick -x 83cc03fc76b66793b6c36175624a8cd2bc3a6ad8 9ad8ae35cef28df8419031271044f3ad4cd1f4b5 0c723f647f806a870641256710ecce453d6437f3 2d88a5f17a118bbb3e4663196931b98df3321c81 7b136032a56ca0bf1eac8d32bbf298a8dafdf976 0c7a9deaddaec0758aa8177fe1b5a1b187c5ffa4
```
