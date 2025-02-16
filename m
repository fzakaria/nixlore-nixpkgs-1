From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcoin-research: cleanup and refactor to use cmake
Date: Sun, 16 Feb 2025 01:10:20 +0000
Message-ID: <298240.c2661175412@nixpkgs.nixlore.dev>
In-Reply-To: <298240@nixpkgs.nixlore.dev>
References: <298240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298240#issuecomment-2661175412
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GiggleSquid Does [gridcoin-community/Gridcoin-Research#2754](https://github.com/gridcoin-community/Gridcoin-Research/pull/2754) eliminate the need for the patch? BTW CMake also builds a vendored bdb if you do not pass the relevant flags IIRC.

I've let this go stale and will close.

You're right, my patch was fixed upstream.

And I wasn't aware of the bdb with cmake. I'll be updating soon as there is a new release and I'll be re-looking into build changes again in the future
