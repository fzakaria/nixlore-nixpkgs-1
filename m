From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 00:33:19 +0000
Message-ID: <293838.c2035855895@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035855895
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More like no longer needs to be tested via CI, because for most packages there'll be nothing to test.

*most* packages.  the entire point of testing is to catch edge cases.

> As soon as ‘everyone’ is more than one nice-to-have link in the search app, I'll entertain this objection.

well guess what, i have immediate plans for other stuff i would like to do with it so... yeah it's more that nixos-search

> As already noted, addressing eval errors outside of Nix is easier than inside, and consumers can always filter the packages down to a set they're interested in. 

as already noted, doing so results in massive performance penalties.

> You're proposing changing what src attributes are required to evaluate under what conditions just so that you can put logic intended to populate a search result field in Nixpkgs instead of in the search app—this is clearly a case of the tail wagging the dog.

this is simply misrepresenting my intent.  i already said there are other usecases.  i would really appreciate if people would stop telling me what i want.
