From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Tue, 01 Jul 2025 15:21:37 +0000
Message-ID: <421201.c3024497905@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3024497905
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the risk is with the depending package if they're going to use `overrideAttrs`.
> 
> Yes, that's what I like about `overrideAttrs`. It shouldn't be up to the maintainer of package A to make sure the overridden version of it that package B uses still works.

This is not how maintainers feel in practice.  And maintainers (domain experts) also need to have a chance to say no to irresponsible overrides of packages, like how we have the "no new downstream kernels" rule.  With overrideAttrs rather than proper abstractions, there's no possibility of quality  control for these overrides.
