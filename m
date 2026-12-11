From: "rodriguezvillalobosramiro178-cpu" <rodriguezvillalobosramiro178-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate documentation for language specific libraries in nixpkgs manual
Date: Fri, 11 Dec 2026 21:38:50 +0000
Message-ID: <126375.c7635758207@nixpkgs.nixlore.dev>
In-Reply-To: <126375@nixpkgs.nixlore.dev>
References: <126375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126375#issuecomment-7635758207
X-GitHub-Login: rodriguezvillalobosramiro178-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Algunos ecosistemas en nixpkgs tienen su propia biblioteca específica con un conjunto de funciones auxiliares. Algunos ejemplos que conozco son `coqPackages`y `haskellPackages`. Sería conveniente que se generara su documentación y se añadiera al manual de nixpkgs.
> 
> Por lo que puedo ver, se necesitarían los siguientes elementos para que esto sea posible:
> 
> * [ ]  Patch `nixdoc` to allow specifying the prefix in an alternative way: Instead of `lib.${category}`, we'd need to be able to specify `haskell.lib` or `coqPackages.lib`[ ]  Allow alternative lib source locations in `doc/doc-support/lib-function-docs.nix`[ ]  Make `doc/doc-support/lib-function-locations.nix` understand the alternative locations[ ]  Decide where to include the documentation — _in_ the language specific section would be nice, but this does not seem to be possible easily since our markdown based setup for those sections doesn't allow inclusions of sub sections (?!). Alternatively we can use the default lib section where `lib.*` is documented currently.
> 
> cc[@tazjin](https://github.com/tazjin)(nixdoc)[@ryantm](https://github.com/ryantm)(mmdoc) @NixOS/haskell[@CohenCyril](https://github.com/CohenCyril)(Coq extra-lib)
