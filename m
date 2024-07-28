From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Sun, 28 Jul 2024 04:14:11 +0000
Message-ID: <330563.c2254336937@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2254336937
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this specific example happens to be fine from a human point of view because most people won't expect `lib.kernel.lib.mkForce` to be a thing.

However, if we talk about a _generalisable_ rule, what would be the negative to disallowing escaping-with? (Especially if the checks only affect files that passed in the past or new files?)
