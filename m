From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 02 Jan 2025 12:06:46 +0000
Message-ID: <327982.c2567676873@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2567676873
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I spent some time tinkering with this only to later realize Firefox itself doesn't build on `aarch64-darwin` (my current machine) via nixpkgs.
> 
> FWIW firefox-unwrapped now builds on darwin thanks to some recent hard work by Randy Eckenrode (@reckenrode ). See "#350384" and "#346043".
> 
> Latest nixpkgs-unstable isn't in hydra but e.g. this one is:
> 
> ```
> nix build -L github:nixos/nixpkgs/af51545ec9a44eadf3fe3547610a5cdd882bc34e#legacyPackages.aarch64-darwin.firefox-unwrapped
> ```

But the problem is we need to switch to `buildMozillaMach` as [stated a comment from @emilazy here](https://github.com/NixOS/nixpkgs/pull/363992#pullrequestreview-2523997020) which takes a lot of work and basicly rewrites the package as of right now which is huge work on itself, it will be switched to `buildMozillaMach` soon as I will be starting to rewrite it on the weekend and hopefully can get it out with the `buildMozillaMach` which I don't yet know if it's possible as it is not structured as a firefox browser fork.
