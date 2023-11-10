From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 17:53:32 +0000
Message-ID: <266270.r1725284282@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#pullrequestreview-1725284282
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for taking this on, it has also been bugging me!

So, if this were to go in as-is, I'd request that we do it after release, to give the ecosystem time to stablilize.

However, I'd prefer to stay backwards-compatible (with out-of-tree users of `services.postgres`) anyway, and if we turn usage of `ensurePermissions` into a warning, I'd be more than OK with trying to squeeze this into the release ...
