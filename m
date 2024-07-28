From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Sun, 28 Jul 2024 11:20:20 +0000
Message-ID: <330563.c2254480904@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2254480904
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel strongly about how we reduce the use of `with`, and I'd be happy to see any rule implemented.
You could even start with banning triple `with`, or immediate nestings of it, ie matching `with a; with b; c`, but not `with a; x: with b; x foo bar`.
Those are simple rules that I think would be uncontroversial, and gives you a starting point for more effective rules, and you might find something along the way.
