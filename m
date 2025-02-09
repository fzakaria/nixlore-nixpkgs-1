From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.manim: fix build
Date: Sun, 09 Feb 2025 03:54:44 +0000
Message-ID: <380526.c2646054853@nixpkgs.nixlore.dev>
In-Reply-To: <380526@nixpkgs.nixlore.dev>
References: <380526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380526#issuecomment-2646054853
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 380526`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13222069418

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-380526-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j272rn7krjkxxqkwym7h5cpcdfgaq887-git-sim-0.3.5 \
  /nix/store/j8h7kx1w2rzfxg7c44df8y1v7dsh6l5l-git-sim-0.3.5-dist \
  /nix/store/qn71vaqhj3ssyncnay7ifwmcrfw6ins6-python3.12-manim-slides-5.4.2 \
  /nix/store/3qm8c75c7fmm9lhkp4igbsqmrj0aw7rc-python3.12-manim-slides-5.4.2-dist \
  /nix/store/lwdfrpw0qhzmpyi2wz3bbrlji6knrg4l-python3.12-manim-0.19.0 \
  /nix/store/0g9ckypdfq33a8ji6s7lcj64sbigsj9z-python3.12-manim-0.19.0-dist \
  /nix/store/k0wifa4mzlrkw51l1c210fxp8am30kq3-python3.12-manim-slides-5.4.2 \
  /nix/store/bdizi1254dzrdgqbx9qhsavhp0xy20y1-python3.12-manim-slides-5.4.2-dist \
  /nix/store/p3i5357kwgrngaiixqc2297lpvaiayzc-python3.13-manim-slides-5.4.2 \
  /nix/store/jxg8p2xqi2151ki085krbzy810xk1s6d-python3.13-manim-slides-5.4.2-dist \
  /nix/store/xjydw25d01rhbkb6m6lc98cccsv32727-python3.13-manim-0.19.0 \
  /nix/store/i8hgbc8hiza8nippp1v3aikhj2yn3dgy-python3.13-manim-0.19.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-380526-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s5jmxr5hydpmq83d1bswaxr9pcqhmmqa-git-sim-0.3.5 \
  /nix/store/nnmyl9wji1my7pzg6vc9kz1y4yik8ib0-git-sim-0.3.5-dist \
  /nix/store/0k75nvr35kr3w321xw188ly41f16mrpj-python3.12-manim-0.19.0 \
  /nix/store/s41qx1gs2nyyw3a66gsiwihap1a80awv-python3.12-manim-slides-5.4.2 \
  /nix/store/0y7r73kxgl6cpzk5d7mwbs20y2jd9hjj-python3.12-manim-slides-5.4.2-dist \
  /nix/store/3pg0gprz8n62cyba53jl0qzrk344q8na-python3.12-manim-0.19.0-dist \
  /nix/store/kki599ayskk95xvmbinybhfpmygpvrf7-python3.12-manim-slides-5.4.2 \
  /nix/store/yd017pl8qcp14d4vqhy8r1zk6zqmjl7s-python3.12-manim-slides-5.4.2-dist \
  /nix/store/splq58aj3x5ddza29nvcf6spi6jwh0f2-python3.13-manim-0.19.0 \
  /nix/store/gqc1alz2ffzg6pwdhqbic4z4j0cr8f5i-python3.13-manim-slides-5.4.2 \
  /nix/store/mvwh3z60gfhipnkq8a3bc5vnya93cd20-python3.13-manim-slides-5.4.2-dist \
  /nix/store/f3y3wdrxhwzdzzx6s1a93y4v34j4mzj4-python3.13-manim-0.19.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- git-sim
- git-sim.dist
- manim (python312Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python312Packages.manim.dist)
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python313Packages.manim
- python313Packages.manim-slides
- python313Packages.manim-slides.dist
- python313Packages.manim.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- git-sim
- git-sim.dist
- manim (python312Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python312Packages.manim.dist)
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python313Packages.manim
- python313Packages.manim-slides
- python313Packages.manim-slides.dist
- python313Packages.manim.dist
