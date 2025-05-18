From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refactor
Date: Sun, 18 May 2025 16:54:25 +0000
Message-ID: <408029.c2889096249@nixpkgs.nixlore.dev>
In-Reply-To: <408029@nixpkgs.nixlore.dev>
References: <408029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408029#issuecomment-2889096249
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, those two PRs happening on the same day is just a coincidence then?

I also wonder: how big is the demand for this package, if it at all exists?

At least the change looks good, builds, works fine (although I haven't tested the update script but it just looks like a reformat). We can merge this right now at least and discuss whether or not to drop in the other PR I guess.

Why the `optional` -> `optionals` though? Is it another one of those #387072's? It's all the same to me though.
