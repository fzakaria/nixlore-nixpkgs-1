From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 14:44:33 +0000
Message-ID: <320189.c2194920347@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#issuecomment-2194920347
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What exact command did you use to test building?
> > `nix-build -A dmt-core` wouldn't work as-is.
>
> `nix-build -E 'with import <nixpkgs> {}; pkgs.python3Packages.callPackage ./package.nix {}'`

Don't callPackage it manually, the whole point of having nixpkgs is that people don't have to run that themselves. Please use the command I provided.
