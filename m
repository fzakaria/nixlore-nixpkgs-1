From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: make build helpers able to use `finalAttrs` and actually use them
Date: Sun, 22 Jun 2025 11:56:31 +0000
Message-ID: <418706.c2994149109@nixpkgs.nixlore.dev>
In-Reply-To: <418706@nixpkgs.nixlore.dev>
References: <418706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418706#issuecomment-2994149109
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly don't fully understand the implications of this PR, but from the description of extendMkDerivation found [here](https://noogle.dev/f/lib/extendMkDerivation) this seems like an improvement.
Given that the build stays exactly the same I don't see a reason not to do this.
My understanding of Nix is so limited that I can barely update a package without additional handholding, but I also don't know how to request a more experienced persons review.
