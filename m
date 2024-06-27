From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: 2022-08-31-a0ddab6 -> <version>-unstable-2024-05-07
Date: Thu, 27 Jun 2024 11:28:44 +0000
Message-ID: <322767.c2194436840@nixpkgs.nixlore.dev>
In-Reply-To: <322767@nixpkgs.nixlore.dev>
References: <322767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322767#issuecomment-2194436840
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream doesn't use releases, branches, or tags

When I initially packaged this I wasn't aware of:

> passthru.updateScript = unstableGitUpdater { };

Can be executed as:

> nix-shell maintainers/scripts/update.nix --argstr package ocamlPackages.reason-native.paste

Things need to be tweaked a bit. But it could prove helpful in case you want to keep it fresh, not that upstream is changing much.
