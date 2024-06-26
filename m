From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.flax`
Date: Wed, 26 Jun 2024 08:18:20 +0000
Message-ID: <322586.c2191098891@nixpkgs.nixlore.dev>
In-Reply-To: <322586@nixpkgs.nixlore.dev>
References: <322586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322586#issuecomment-2191098891
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked at the package information on [mynixos.com](https://mynixos.com) and it stated that the `python312Packages.flax` was not broken

https://github.com/NixOS/nixpkgs/blob/59b1aef59071cae6e87859dc65de973d2cc595c0/pkgs/development/python-modules/ipython-genutils/default.nix#L16-L17 is what indicates that the package isn't available for a certain python interpreter version. mynixos isn't an official tool, so we don't have control over how they display that information, but ultimately the most straightforward way to know if some package's dependency tree is buildable, is to try to build it.
