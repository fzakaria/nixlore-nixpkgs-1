From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: stylix
Date: Tue, 20 Aug 2024 08:29:14 +0000
Message-ID: <336016.c2298279449@nixpkgs.nixlore.dev>
In-Reply-To: <336016@nixpkgs.nixlore.dev>
References: <336016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336016#issuecomment-2298279449
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stylix` is much more than a package, and I think that including it into nixpkgs/NixOS directly, requires much more work than just adding a "build recipe" and a module. There is also a lot of documentation to transfer over (we don't want to repeat the yarn2nix debacle, don't we).

If this really is a wanted thing, then in my opinion the stylix maintainer (@danth) has to be a big part of the work.

I also think that a tight integration slows down the potential of stylix, as its further development will have to be tied to the nixpkgs release cycle.
