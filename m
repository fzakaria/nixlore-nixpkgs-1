From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftowrite: init at 2021.05.03
Date: Wed, 29 Jan 2025 19:24:07 +0000
Message-ID: <377379.c2622637571@nixpkgs.nixlore.dev>
In-Reply-To: <377379@nixpkgs.nixlore.dev>
References: <377379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377379#issuecomment-2622637571
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377379`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13038788371

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377379-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4nmws47fgcsj412dx80g34vlr4nmiary-python3.12-pdftowrite-2021.05.03 \
  /nix/store/kv3ys2b3529zrhb9779p4jh2arr80ir8-python3.12-pdftowrite-2021.05.03-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377379-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kzi30l2zdpxr77m2a67sl9v6fw0fl7wm-python3.12-pdftowrite-2021.05.03 \
  /nix/store/5jx0lk7z0p7jf9mp6l9fa2iq8l822xl1-python3.12-pdftowrite-2021.05.03-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pdftowrite
- pdftowrite.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pdftowrite
- pdftowrite.dist
