From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Mon, 29 Jul 2024 22:08:26 +0000
Message-ID: <330563.c2257093877@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2257093877
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall, I believe that the `escaping-with` diagnostic can sometimes be overly pedantic. However, in other cases, it does help us detect errors in new pull requests. 

Therefore, it might be beneficial to establish a set of rules that permit certain "acceptable" patterns. For instance, using `lib` and `pkgs` in `with xxx;` is widely accepted by the Nix community. We can almost always assume these bindings refer directly to `nixpkgs/lib` and `nixpkgs` itself.
