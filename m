From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:43:11 +0000
Message-ID: <418218.c2992371446@nixpkgs.nixlore.dev>
In-Reply-To: <418218@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#issuecomment-2992371446
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Being honest for quite a few things you've changed I'm not quite sure why we need to change them.

I mostly wanted to make the expression look more standard. In particular `pname` and `version` were in a very odd spot.
I also wanted the use of `finalAttrs` to make a little more sense.
Actually, I'd prefer to move around even more things so that the order of the attributes makes sense, e.g. `offlineCache` and `postPatch` should be right below `src`.
