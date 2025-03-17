From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Mon, 17 Mar 2025 22:42:44 +0000
Message-ID: <384329.c2731116744@nixpkgs.nixlore.dev>
In-Reply-To: <384329@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#issuecomment-2731116744
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384329-to-release-24.11 origin/release-24.11
cd .worktree/backport-384329-to-release-24.11
git switch --create backport-384329-to-release-24.11
git cherry-pick -x 68503547dfdca7ee29cd95da178cff55512ba90b 3e0553a4c99469ee86574c17ae4b3f814d5d1e5d ad3973d6770ba34221219e9d931180d9696aa917 612dfe65a789a8d3ab0ba4dcea149a8cbe6179d9 30f10f1122d1e2d92deeee525830657070432059 b83d795fb5ac7cba717764a12aa6f9ac67956978
```
