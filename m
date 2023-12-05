From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 05 Dec 2023 20:10:22 +0000
Message-ID: <269551.c1841541319@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1841541319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But isn't it sometimes interesting to have out of sync messages? For instance if in NixOs 24.11 they introduce a new `nix.new-ld` option, then someone running NixOs 23.11 would get an error when enabling this option. Which means that we would need to add in the page "if you run XXX if you run YYY" which makes it quite unclear for the user. In my opinion, a simple message specific to your own NixOs version that you can easily copy/paste seems simpler for the user…

That is a valid argument, I don't think it's a big problem though. It's very common to see fragments like "introduced in Version XXX" in documentation.

> Also, I guess we should at some point put a full documentation for packaging binaries ([my own "doc"](https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos)) and generic derivations ([my other own "doc"](https://unix.stackexchange.com/questions/717168/how-to-package-my-software-in-nix-or-write-my-own-package-derivation-for-nixpkgs)) Would this mean that we would have 3 pages in nix.dev:
> 
>     1. the small error message

I don't think that should be part of nix.dev.

>     2. the long doc "how to run binaries"

:100: 

>     3. the longer doc "how to create derivations"

That would be great, there is already [a tutorial](https://nix.dev/tutorials/packaging-existing-software) on this, but if there's anything else to teach we should extend this one or have another one.

> By the way, would you like me to submit the above answers I wrote to nix.dev (the one for generic derivations is more polished, I would certainly need some work to make the second doc less messy), or do you prefer to come up with your own (or maybe another one is already in the process of being written?).

Those are very extensive, it would be great to incorporate them into the official documentation! Submitting them as a draft PR would be good as a first step, the docs team can then give feedback.

Ideally take a look at the existing landscape on nix.dev to get a feel for it, especially the sections under [Contributing Documentation](https://nix.dev/contributing/documentation/)
