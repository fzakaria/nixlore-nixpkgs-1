From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-glightbox: init at 0.4.0
Date: Mon, 27 Jan 2025 23:46:43 +0000
Message-ID: <376757.c2617186192@nixpkgs.nixlore.dev>
In-Reply-To: <376757@nixpkgs.nixlore.dev>
References: <376757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376757#issuecomment-2617186192
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 376757`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13000512335

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-376757-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wi58abjyiggn4393lmwy4zsdpskinh9v-python3.12-mkdocs-glightbox-0.4.0 \
  /nix/store/kv6rhxp5b29sjcwm4lwnfpsqzdl9l1qz-python3.12-mkdocs-glightbox-0.4.0-dist \
  /nix/store/w341nsgqlm3lx7kk2d7sfwz7zjrc4186-python3.13-mkdocs-glightbox-0.4.0 \
  /nix/store/ki9w1i9mz6cfqzy2f3gpamz3p529fm65-python3.13-mkdocs-glightbox-0.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-376757-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/12597f8cv9ykpmyf2kmfkz6p8d4zvfx5-python3.12-mkdocs-glightbox-0.4.0 \
  /nix/store/fwqskfxnkc2q64w46dcm1lvnb3pf2srl-python3.12-mkdocs-glightbox-0.4.0-dist \
  /nix/store/jib85wcxzr8jrlmr9bi3kpwyvccb9d83-python3.13-mkdocs-glightbox-0.4.0 \
  /nix/store/1y0c8jhdb3r21qqwzrd0872ygz7v6g7q-python3.13-mkdocs-glightbox-0.4.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-376757-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0h8vq8qf99kw1r0i9paqp3373p6r0ly6-python3.12-mkdocs-glightbox-0.4.0 \
  /nix/store/jmx172g7b3jh068jyj1wqbw4w08y30c0-python3.12-mkdocs-glightbox-0.4.0-dist \
  /nix/store/7k7wq4f3xy01z5193jcn7xyvnxnvvm3p-python3.13-mkdocs-glightbox-0.4.0 \
  /nix/store/fj64c9c641sxwqywzi194j5m3nzvh761-python3.13-mkdocs-glightbox-0.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-376757-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xmkn099pddwkaybk6jwb6h4hwfxgas0x-python3.12-mkdocs-glightbox-0.4.0 \
  /nix/store/86vcnmck7nw3jnrgjvw18zrip46aj436-python3.12-mkdocs-glightbox-0.4.0-dist \
  /nix/store/asl838blgya6cwgvhw00mi9nq68xrh8c-python3.13-mkdocs-glightbox-0.4.0 \
  /nix/store/vk7hf2mgqajwkqn0yiwlr9fcaj9r0hc5-python3.13-mkdocs-glightbox-0.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
