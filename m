From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix availability of libexec tools
Date: Thu, 03 Apr 2025 10:19:49 +0000
Message-ID: <395155.c2775243451@nixpkgs.nixlore.dev>
In-Reply-To: <395155@nixpkgs.nixlore.dev>
References: <395155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395155#issuecomment-2775243451
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two automated GitHub tests are failing, but I can't see why. The diff should be alright.
> Yeah, I'm looking at the exact same cause, maybe I've messed up with the
> being rebased onto a merge base of master and staging
> part suggested above.

The diff looks fine to me, and <del>should</del> shouldn't cause any eval breakage.

Will run a local build/test
