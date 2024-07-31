From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-etcd: disable tests on aarch64
Date: Wed, 31 Jul 2024 22:02:12 +0000
Message-ID: <331082.c2261534516@nixpkgs.nixlore.dev>
In-Reply-To: <331082@nixpkgs.nixlore.dev>
References: <331082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331082#issuecomment-2261534516
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to check – do you know if this package mostly works on AArch64 despite the tests failing or is this just to get other builds unblocked?

I expect this works, but I can’t confirm. From my brief research into etcd on aarch64 it seems that it should work fine on the older releases but was marked as unsupported for whatever reasons.

I only stumbled over the breakage because the patroni bump failed to build on aarch64-linux. 

Thanks @emilazy. I completely understand the impatience with slow CI and often merge without waiting on Darwin myself.
