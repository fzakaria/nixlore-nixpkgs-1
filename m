From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpressPackages.plugins.wp-fail2ban-addon-contact-form-7: init at 2.0.0
Date: Sun, 29 Dec 2024 14:34:47 +0000
Message-ID: <332807.c2564743895@nixpkgs.nixlore.dev>
In-Reply-To: <332807@nixpkgs.nixlore.dev>
References: <332807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332807#issuecomment-2564743895
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-332807-to-release-24.11 origin/release-24.11
cd .worktree/backport-332807-to-release-24.11
git switch --create backport-332807-to-release-24.11
git cherry-pick -x 1833c5e32eb170d4b53cc98d971ce50683e9df55
```
