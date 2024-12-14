From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Sat, 14 Dec 2024 13:32:02 +0000
Message-ID: <360771.c2543111475@nixpkgs.nixlore.dev>
In-Reply-To: <360771@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#issuecomment-2543111475
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The interface I expected for `replaceVarsWith` was an [adapted `stdenv.mkDerivation`](https://github.com/NixOS/nixpkgs/pull/234651), rather than a function of three arguments. I'm open to a function of three arguments, but I need to wrap my head around it.

I tried the approach with one attrset as argument in a fixup commit. I like it more as well. It also makes the diff nicer to read.

> Regarding #360576, it's sort of a brute-force approach, and I don't like it as much as I like a general-purpose `replaceAttrsWith`.

I put lsb-release back in and moved it to the new replaceVarsWith as well.
