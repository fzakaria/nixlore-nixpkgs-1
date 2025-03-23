From: "spdegabrielle" <spdegabrielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket compiler unable to build executables because it is misclassified as interpreter?
Date: Sun, 23 Mar 2025 12:52:59 +0000
Message-ID: <350232.c2746197159@nixpkgs.nixlore.dev>
In-Reply-To: <350232@nixpkgs.nixlore.dev>
References: <350232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350232#issuecomment-2746197159
X-GitHub-Login: spdegabrielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This "classification" in either compiler or interpreter is only used to sort the nix files defining packages somewhat, so humans & computers have it easier navigating the large amount of Nix files. This classification does not result in a technical difference by itself. The only technical difference for Nix when building these packages (except their different `default.nix` files) is given in `top-level/all-packages.nix`:
> 
> https://github.com/NixOS/nixpkgs/blob/1997e4aa514312c1af7e2bda7fad1644e778ff26/pkgs/top-level/all-packages.nix#L14355
> 
> https://github.com/NixOS/nixpkgs/blob/1997e4aa514312c1af7e2bda7fad1644e778ff26/pkgs/top-level/all-packages.nix#L16486-L16488
> 
> IMO this is just a issue duplicate to [#11698](https://github.com/NixOS/nixpkgs/issues/11698) which you mentioned yourself and which is still open.

Thanks for the clarification 
closing as this duplicates #11698
