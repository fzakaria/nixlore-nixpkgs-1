From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sun, 30 Mar 2025 09:57:59 +0000
Message-ID: <377785.c2764480865@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2764480865
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The CUDA build seems to be broken:
> 
> Works for me. Can you post the full traceback, it seems like you posted only the top part. Also is this on x86_64-linux?
> 
> My torch is in `/nix/store/s4iwqbz8cb1vzl02cr45lknr1w5pms50-python3.12-torch-2.6.0` so you probably have different inputs? Are you on commit `bf28b42fdd24fffb3444fb6e577ebb493fd92f8c`?

I rebased on `master`. Actually, the entire compilation is fine, it only fails at the `importsCheckPhase`...
This was on `aarch64-linux`.
