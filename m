From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.scfg: init at 0.5
Date: Fri, 20 Jun 2025 13:33:38 +0000
Message-ID: <417260.c2991673793@nixpkgs.nixlore.dev>
In-Reply-To: <417260@nixpkgs.nixlore.dev>
References: <417260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417260#issuecomment-2991673793
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t know what the SOBM is, but this package is unusable if you don’t propagate enough of its build inputs:
> 
> ```
> $ ocamlfind query -r scfg
> ocamlfind: Package `bos' not found - required by `scfg'
> ```

The Software Bill Of Materials (SBOM) is the declarative list of dependencies for a package. IMO, this is poor design that ocaml + nix requires inputs to be propogated in order to function.
