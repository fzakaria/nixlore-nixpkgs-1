From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Fri, 31 Oct 2025 00:07:25 +0000
Message-ID: <354513.c3470760225@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-3470760225
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not everyone has "Nix packaging" in it's pure form as a hobby and sometimes just need to get work done and get on with their live.

The whole reason I'm using NixOS is to do this. The `nix-ld` module is a step backwards into the Arch Linux days when everything breaks and collides due to ABI incompatibilities. Too many updates would require manual intervention. Using `nix-ld` wrapping per-program or per-shell would be fine, but this whole global library path concept is known to be broken (and at that point you might as well just use tne nix-packaged thing).

I repeat: this is NOT about some academic notion of "purity"; this is about the `nix-ld` module taking the problem that nix solved 20 years ago and bringing it back to NixOS and making the average beginner user even more confused.
