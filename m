From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] SDL: adoptions and refactors
Date: Fri, 10 May 2024 22:08:05 +0000
Message-ID: <308379.c2105327410@nixpkgs.nixlore.dev>
In-Reply-To: <308379@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379#issuecomment-2105327410
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (not silent, but also not in title)

The body of message is not sufficient?
I will then split the removals.

> inits a new attrpath and changes the default SDL input of vp: 

`vp` works very well with regular SDL1. It does not look "fair" to force SDL_sixel on it.
So I created a `vpWithSizel`  to allow the old behavior.
