From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.monty: disable flaky test
Date: Mon, 22 Jul 2024 02:22:32 +0000
Message-ID: <329040.c2241922086@nixpkgs.nixlore.dev>
In-Reply-To: <329040@nixpkgs.nixlore.dev>
References: <329040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329040#issuecomment-2241922086
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329040` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python311Packages.atomman
- python311Packages.atomman.dist
- python311Packages.pymatgen
- python311Packages.pymatgen.dist
- python311Packages.sumo
- python311Packages.sumo.dist
- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist

  4 packages built:

- python311Packages.monty
- python311Packages.monty.dist
- python312Packages.monty
- python312Packages.monty.dist

pymatgen is broken on hydra, the rest of the failures depend on pymatgen
