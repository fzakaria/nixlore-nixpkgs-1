From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: build with private components, adjust license
Date: Wed, 15 May 2024 14:20:38 +0000
Message-ID: <311924.c2112683082@nixpkgs.nixlore.dev>
In-Reply-To: <311924@nixpkgs.nixlore.dev>
References: <311924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311924#issuecomment-2112683082
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of updating the `floorp` package to include the new unfree redistributable license, an alternative approach would be to add a new `floorp-unfree` package that includes these components.

Well, the thing is - from a maintainability standpoint, I'd definitely only keep one package. Also having _another_ build for a Firefox fork in the tree significantly burdens Hydra even more, since these are one of the most expensive packages to build, as you can imagine. 

I do not consider myself in really the position to decide that - I think the best would be to drop by in the _Nix Mozilla_ Matrix channel (https://matrix.to/#/#mozilla:nixos.org), link this PR and discuss it there maybe a bit.

In any case, I am **not** willing to maintain any proprietary code/packages, and never will. 
This means someone else has to do that, and that's - especially given this is a browser, so a very security-critical application - sometimes not an easy task. (e.g. timely updates are a must)

Would you be willing to take maintainership, regardless of which way we go here?
