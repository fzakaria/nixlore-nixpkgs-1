From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/OWNERS: add kernel team to linux-kernels.nix
Date: Sun, 22 Jun 2025 18:45:55 +0000
Message-ID: <418960.c2994371908@nixpkgs.nixlore.dev>
In-Reply-To: <418960@nixpkgs.nixlore.dev>
References: <418960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418960#issuecomment-2994371908
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you point me at a PR where you expect them to work? And maybe one where they actually worked?

OK, so I think what happened is

* code-owner pings used to work in the past (I know that because I once implemented a nasty hack to get ofborg to actually ping)
* it broke (probably because of the move to a JSON file?)
* we stopped pinging each other (or forgot) at the past PRs and that's why I noticed.

Sorry, I'll retract my question.

@alyssais in that case, would you mind, adding e.g. `pkgs/os-specific/linux/kernel` to our "owned" paths as well?
