From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Sun, 28 Jul 2024 04:33:39 +0000
Message-ID: <327063.c2254340238@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2254340238
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course if we have computed derivations as in [NixOS/rfcs#92](https://github.com/NixOS/rfcs/pull/92) than we could make this whole thing a lot more elegant and compute these crate fetcher derivation at build time instead of runtime.

Dynamic derivations are still not complete, but it would be great to have some help putting the final touches on it and starting to build out the necessary libraries and user-facing components.
