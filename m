From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Mon, 25 Mar 2024 18:01:28 +0000
Message-ID: <298680.c2018592690@nixpkgs.nixlore.dev>
In-Reply-To: <298680@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#issuecomment-2018592690
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aka `transpose` or `sequence` in other functional languages

I don't think I've ever seen this operation be called that? Transposing usually means diagonally mirroring a Matrix.

`cartesianProductOfSets` is a bit too long imo, I think we could shorten it to `cartesianProduct` though, otherwise it seems like a fitting name.

And then I think `mapCartesianProduct` would be best because it's the same as `map f . cartesianProduct a`.
