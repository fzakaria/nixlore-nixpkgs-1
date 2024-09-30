From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Mon, 30 Sep 2024 12:34:25 +0000
Message-ID: <267301.c2383064272@nixpkgs.nixlore.dev>
In-Reply-To: <267301@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#issuecomment-2383064272
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer a solution that expose these parameters directly to the user:
> 
> * it's more standard for the user (=the person using pkgs.qgis in their nix files)
> * it's more discoverable for the user (the only place they have to look at is the parameters of default.nix, they don't have to 1/ find where other files are imported 2/ look in these other files)
> 
> Granted, it's a bit more boilerplate for us because we have to propagate every parameters, but I prefer that than to put the burden on users.
> 

I agree. 

> Btw, I think we should also document these options in `meta.longDescription`, so that they appear in search.nixos.org.

Yes.
