From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.philips_airpurifier_coap: init at 0.28.0, python3Packages.aioairctrl: init at 0.2.5
Date: Wed, 11 Dec 2024 19:18:17 +0000
Message-ID: <359651.c2536908056@nixpkgs.nixlore.dev>
In-Reply-To: <359651@nixpkgs.nixlore.dev>
References: <359651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359651#issuecomment-2536908056
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-359651-to-release-24.11 origin/release-24.11
cd .worktree/backport-359651-to-release-24.11
git switch --create backport-359651-to-release-24.11
git cherry-pick -x b7ee10f466147f486f7f08c46217688ae166b2f4 30380af03328c73d2ec04d683a2afbe9d33b925a
```
