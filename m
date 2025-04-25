From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: fix post extract commands and prevent updates
Date: Fri, 25 Apr 2025 22:44:55 +0000
Message-ID: <401415.c2831555292@nixpkgs.nixlore.dev>
In-Reply-To: <401415@nixpkgs.nixlore.dev>
References: <401415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401415#issuecomment-2831555292
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is passing src manually to passthru ok? I made `nix-shell maintainers/scripts/update.nix --argstr package beeper` work this way. Otherwise I would prefer a solution without nix-update, but for me this seems to be the cleanest way.

I'm not as familiar with it as @jshcmpbll - any thoughts? Are we trying to move away from `nix-update` in general?
