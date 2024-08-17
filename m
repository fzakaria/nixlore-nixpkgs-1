From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.funsor: fix on both linux and darwin
Date: Sat, 17 Aug 2024 21:57:40 +0000
Message-ID: <335471.c2294996555@nixpkgs.nixlore.dev>
In-Reply-To: <335471@nixpkgs.nixlore.dev>
References: <335471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335471#issuecomment-2294996555
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335471` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.flowmc
- python311Packages.flowmc.dist
- python311Packages.pymc
- python311Packages.pymc.dist

  8 packages failed to build:

- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.corner
- python311Packages.corner.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.corner
- python312Packages.corner.dist

  8 packages built:

- python311Packages.funsor
- python311Packages.funsor.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python312Packages.funsor
- python312Packages.funsor.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
