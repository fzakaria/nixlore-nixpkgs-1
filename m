From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Fri, 05 Sep 2025 11:48:24 +0000
Message-ID: <377827.c3258070339@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-3258070339
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts about how to this well, in a way that is actually maintainable and well-structured while not requiring vast repetitive sections of code:
https://hedgedoc.grimmauld.de/s/X2Fg3qRZv#

Feedback welcome (preferrably in the [nixos systemd matrix room](https://matrix.to/#/!SsuQHVzf59iBgk6YIm:0upti.me?via=nixos.org&via=matrix.org&via=envs.net)), i do expect this has some ways to go before it is actually well thought-out. But i now realize my PR was a bit over-eager and wouldn't scale super well.
