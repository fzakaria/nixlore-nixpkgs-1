From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.flax`
Date: Wed, 26 Jun 2024 07:53:21 +0000
Message-ID: <322586.c2191052017@nixpkgs.nixlore.dev>
In-Reply-To: <322586@nixpkgs.nixlore.dev>
References: <322586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322586#issuecomment-2191052017
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get this error similar to [this](https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2185472893).

Which is already being discussed under #321920.

> it still exists for `python312Packages.flax`, and the package isn't marked broken either

It pretty explicitly tells you that python 3.12 is unsupported for the `ipython-genutils` dependency, not sure what more can be done here?

btw, neither of these errors are related to flax.
