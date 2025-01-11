From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/rustic: init module"
Date: Sat, 11 Jan 2025 21:32:36 +0000
Message-ID: <373035.c2585452397@nixpkgs.nixlore.dev>
In-Reply-To: <373035@nixpkgs.nixlore.dev>
References: <373035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373035#issuecomment-2585452397
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (For the "is missing tests", does nixos now have a policy to not add modules without tests? I was the one pushing everyone to integrate tests at the time, but since then I've seen that people land updates that break `passthru.tests` without even commenting on why, so my personal motivation at writing new tests has gone way down)

There is no policy, no.

But given the complexity of the module, potential breakage, especially but not limited to `rustic` still being pre-`1.0.0` and not involving the actual maintainer of the package, I personally find it reasonable to ask for one and as such brought it up as one of the point against the merge of the PR.
