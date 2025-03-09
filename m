From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.45.2 -> 0.45.3
Date: Sun, 09 Mar 2025 11:28:50 +0000
Message-ID: <388401.c2708809915@nixpkgs.nixlore.dev>
In-Reply-To: <388401@nixpkgs.nixlore.dev>
References: <388401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388401#issuecomment-2708809915
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> check if there isn't an open PR already

Sorry, totally forgot that...

> what could have upstream realistically used to build the binaries at the time of release

Thanks, that's brilliant and clear!

> leaving this a draft and making this a -> 0.46.0 PR

How about reverting this PR and making it to be a simple [test](https://github.com/squalus/anytype-flake/blob/master/anytype/test.nix)?
