From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vintagestory: 1.20.11 -> 1.20.12, improve perf, add dtomvan as maintainer
Date: Fri, 27 Jun 2025 19:05:29 +0000
Message-ID: <414847.c3014104821@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847#issuecomment-3014104821
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On another note I do wonder if we can hack dotnet 8 to vintagesupport since dotnet 7 is EOL and marked insecure: This user apparently somehow got to do it https://www.vintagestory.at/forums/topic/11608-add-net-8-support/?page=2#findComment-61003

The problem is:
- ***For the moment*** dotnet7 is still packaged in nixpkgs
- Debugging any potential problems would be left to us
- We really don't want to be maintaining what would effectively be a fork of vintagestory
- This could be a trivial patch, or monstrous

I don't think we're going to make a concerted effort to try right now. But it will become a problem.

It could be as simple as patching the runtime version requirements and it just worksTM.
I don't know what's been deprecated or removed or changed between dotnet 7 & 8 since I'm not a dotnet developer (I just help maintain vintage story bc it's awesome).

If anyone wants to have a go and verify that everything functions as expected then, depending on the size and complexity of the patch, I'd be happy to have a look.
