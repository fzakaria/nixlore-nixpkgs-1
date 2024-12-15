From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Sun, 15 Dec 2024 21:43:56 +0000
Message-ID: <359126.c2544106443@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#issuecomment-2544106443
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther @pluiedev as I've explained in this PR, BinDiffs UI can't be built without propietary YFiles library. I'd also prefer to build packages from source, but #355232:

1) forces by default usage of IDA libraries (which some users **can't get**)
2) even if we make IDA support  optional, it's near impossible to add UI to #355232, while is quite easy to add headless to this PR.
