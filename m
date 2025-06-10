From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] microsoft-edge: re-init at 137.0.3296.68
Date: Tue, 10 Jun 2025 08:12:41 +0000
Message-ID: <411663.c2958107394@nixpkgs.nixlore.dev>
In-Reply-To: <411663@nixpkgs.nixlore.dev>
References: <411663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411663#issuecomment-2958107394
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-411663-to-release-24.11 origin/release-24.11
cd .worktree/backport-411663-to-release-24.11
git switch --create backport-411663-to-release-24.11
git cherry-pick -x 6d2386a54806519a00ac260d0549ad2550a3b25b 7671ffeeeedddae6c1a1d65adb317ac41c7596dd a43a45351f18d86c89065283ee4da0c40a7e600b b65bca35bd25210888388b295e9078c217ae3f2f b4a0df7e4dac0aba2d699aa719cf94f1cbc55a37 c02eb62cbf0778db8ab7901cd21f4e8cdafd2f0d
```
