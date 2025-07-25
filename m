From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Fri, 25 Jul 2025 18:37:35 +0000
Message-ID: <409698.c3119940587@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-3119940587
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FYI, this seems to have broken `python3Packages.duckdb`: https://hydra.nixos.org/eval/1817019?filter=duckdb (broke at the same eval as the version got bumped)
> 
> How come we didn't catch that in `nixpkgs-review`?

It did broke the package on **`aarch64-linux`**.
