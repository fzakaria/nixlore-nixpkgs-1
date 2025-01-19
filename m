From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermostLatest: init at 10.4.1; mattermost: 9.11.6 -> 9.11.7
Date: Sun, 19 Jan 2025 18:10:15 +0000
Message-ID: <373113.c2600965864@nixpkgs.nixlore.dev>
In-Reply-To: <373113@nixpkgs.nixlore.dev>
References: <373113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373113#issuecomment-2600965864
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373113-to-release-24.11 origin/release-24.11
cd .worktree/backport-373113-to-release-24.11
git switch --create backport-373113-to-release-24.11
git cherry-pick -x 6572a7a52a95be7094e3beb8fae311272a53e99a 88ef3d9e3473064e5fcfb0fea4f6e04dfa42db47 cbd54cce90b2c780e91998080c4ac16cf2d380be 3a98e4ee47a034d87eefad32b99eedee0da29b6d 5a5938f361337ad9853e25005c2b3aca1ee2ef95
```
