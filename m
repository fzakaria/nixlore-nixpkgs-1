From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xeus-cling broken
Date: Tue, 30 Jul 2024 08:33:02 +0000
Message-ID: <306782.c2257783808@nixpkgs.nixlore.dev>
In-Reply-To: <306782@nixpkgs.nixlore.dev>
References: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782#issuecomment-2257783808
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rodfersou you can just use the commit I mentioned: https://github.com/codedownio/nixpkgs/commit/9fcd1d95e3df6b2cd75bcba0923c8dd4266a28ce

I.e. if you want it as a flake, just point the Nixpkgs input at it like this:

```nix
inputs.nixpkgs.url = "github:codedownio/nixpkgs/9fcd1d95e3df6b2cd75bcba0923c8dd4266a28ce";
```
