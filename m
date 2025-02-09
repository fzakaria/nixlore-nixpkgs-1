From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.10.7 -> 0.11.5; stalwart-mail.webadmin: 0.1.20 -> 0.1.24
Date: Sun, 09 Feb 2025 15:14:29 +0000
Message-ID: <377252.c2646351409@nixpkgs.nixlore.dev>
In-Reply-To: <377252@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252#issuecomment-2646351409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377252-to-release-24.11 origin/release-24.11
cd .worktree/backport-377252-to-release-24.11
git switch --create backport-377252-to-release-24.11
git cherry-pick -x 6c88e014c683c7d3596aa6e710d1ee439745cbf4 c74acd394fa4b4f5947e3fc6ae39bb27c669e5ff c9f915557538584853a5df4332cc980745cffb4d 36e8d9eb9628a7d92cf54cce06b044ee9fbc25ca
```
