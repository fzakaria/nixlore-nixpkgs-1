From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop
Date: Sun, 16 Feb 2025 01:11:49 +0000
Message-ID: <382379.c2661175778@nixpkgs.nixlore.dev>
In-Reply-To: <382379@nixpkgs.nixlore.dev>
References: <382379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382379#issuecomment-2661175778
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I can't repro on master (95a8839f096fd95c57ab073c2c20cae3dd76dd78) or on your commit (2ff53fe64443980e139eaa286017f53f88336dd0); it builds fine.

I tried rebuilding 5 times, even, in a local nixpkgs clone at 2ff53fe64443980e139eaa286017f53f88336dd0:

```
nix build --impure --expr '(import ./. {}).vesktop.override { withMiddleClickScroll = true; }' --rebuild
```

No error that I can produce.
