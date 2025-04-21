From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 3.3.2 -> 3.4.2
Date: Mon, 21 Apr 2025 14:45:15 +0000
Message-ID: <394129.c2818635172@nixpkgs.nixlore.dev>
In-Reply-To: <394129@nixpkgs.nixlore.dev>
References: <394129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394129#issuecomment-2818635172
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394129-to-release-24.11 origin/release-24.11
cd .worktree/backport-394129-to-release-24.11
git switch --create backport-394129-to-release-24.11
git cherry-pick -x 9d02f876c4326b06ada6ed11052357d7f355ecac f2ebbabda07227ed0a3150124989d330caea457c 9522ab87ff7e1509a85717ebc872116da66e0dcc
```
