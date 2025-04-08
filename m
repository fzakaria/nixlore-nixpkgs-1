From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Tue, 08 Apr 2025 20:40:07 +0000
Message-ID: <379091.c2787608625@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#issuecomment-2787608625
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> here's my cleanup by moving foundationdb to pkgs/by-name #396805

@onny unsure how best to handle this.

In case it's useful, I cherry-picked your commit `c4ac0aeb` on top of this commit series as well, but applying `17d08970` is not straightforward.

If #396805 gets merged then I'll need to manually recraft this commit series on top of files which have moved and changed, and that's a lot of work for no result because this package is effectively useless until we debug the coredump issue.

Any ideas on the coredump issue, or advice on how best to work with #396805 is appreciated 🙏
