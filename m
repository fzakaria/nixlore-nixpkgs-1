From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update packages
Date: Thu, 26 Dec 2024 22:06:00 +0000
Message-ID: <367852.c2563128403@nixpkgs.nixlore.dev>
In-Reply-To: <367852@nixpkgs.nixlore.dev>
References: <367852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367852#issuecomment-2563128403
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367852-to-release-24.11 origin/release-24.11
cd .worktree/backport-367852-to-release-24.11
git switch --create backport-367852-to-release-24.11
git cherry-pick -x 245ff4f757e19bb360189a9df48049315e16bbe4 b23171b4d826cbcc59deb5a90c7c02274c0bad05 8e60cfc23b856139aa3d7239761f7c3b4d683038
```
