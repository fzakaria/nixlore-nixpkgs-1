From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tomlkit: 0.13.2 -> 0.13.3
Date: Tue, 17 Jun 2025 15:54:13 +0000
Message-ID: <414471.c2980924021@nixpkgs.nixlore.dev>
In-Reply-To: <414471@nixpkgs.nixlore.dev>
References: <414471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414471#issuecomment-2980924021
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog mentions https://github.com/python-poetry/tomlkit/issues/387. This is called a fix and not a breaking change, but dependents decided to test the behavior, like nixpkgs and [hatch](https://hydra.nixos.org/build/300239075/nixlog/3). I think that any test that isn't in our tree we should just disable for now, or do as @mweinelt did in [remarshal](https://github.com/NixOS/nixpkgs/blob/0468be86e50abdb0149413e0617435bf88d74346/pkgs/by-name/re/remarshal_0_17/package.nix#L9-L30), just pin to the previous version of tomlkit.
