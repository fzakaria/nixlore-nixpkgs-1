From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: remove incompatible patches, bump git
Date: Tue, 30 Jul 2024 22:21:15 +0000
Message-ID: <330693.c2259304754@nixpkgs.nixlore.dev>
In-Reply-To: <330693@nixpkgs.nixlore.dev>
References: <330693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330693#issuecomment-2259304754
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tuesday, 30 July 2024 17.14.23 GMT-3 caryoscelus wrote:
> @rardiol @DeeUnderscore would you say it would make sense for Bright Nights
> fork package to be included (lets say as bn.nix and bn-git.nix) in the same
> directory or keep them separate? so far it seems the only compilation
> change required (besides different source) `-Wno-ignored-attributes` flag
If it is a fork and is essentially the same derivation and both will evolve 
together I think it makes sense to keep both in the same directory.
