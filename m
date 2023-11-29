From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: improve buildMavenPackage offline mode
Date: Wed, 29 Nov 2023 18:33:52 +0000
Message-ID: <267433.c1832485344@nixpkgs.nixlore.dev>
In-Reply-To: <267433@nixpkgs.nixlore.dev>
References: <267433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267433#issuecomment-1832485344
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The offline mode is only used in one place in nixpkgs, for
> > lemminx.
> 
> How does this change affect out-of-nixpkgs usage? Is it a breaking change worthy of a release note entry?

Good question. The feature is disabled by default and I don't think it was ever promoted much, https://github.com/search?q=buildOffline+path%3A*.nix&type=code doesn't show any usages outside of lemminx. The point of the plugin is to be a 'fixed' version of the maven-dependency-plugin feature, so it _should_ only have positive effects. There can always be bugs, of course, though, and people might not notice they should update the FOD hashes to have the change take effect.

I'd be happy to write a release note entry, but TBH it seems a bit to obscure to be worth mentioning there IMHO
