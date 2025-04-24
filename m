From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.benqprojector: init at 0.1.3
Date: Thu, 24 Apr 2025 21:37:41 +0000
Message-ID: <400094.c2828917585@nixpkgs.nixlore.dev>
In-Reply-To: <400094@nixpkgs.nixlore.dev>
References: <400094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400094#issuecomment-2828917585
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400094-to-release-24.11 origin/release-24.11
cd .worktree/backport-400094-to-release-24.11
git switch --create backport-400094-to-release-24.11
git cherry-pick -x fc2e71670085393fc85dab6676d16458e1b61dd9 27eab49a9e7538ba33dbab889d6860f5b917c6ab 44dd157b6fdd1923e5471e691403ead6d989a608
```
