From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Drop kbrequest.target symlink
Date: Tue, 12 Aug 2025 20:34:23 +0000
Message-ID: <419015.r3112727324@nixpkgs.nixlore.dev>
In-Reply-To: <419015@nixpkgs.nixlore.dev>
References: <419015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419015#pullrequestreview-3112727324
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you rebase this on the latest `staging-next`? We’re running a cycle right now and defer NixOS tests until near the end, so this can get in sooner if you retarget it there. (We avoid merge commits in PRs.)

Happy to land this after that.
