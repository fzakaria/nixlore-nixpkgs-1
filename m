From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-dns: 1.2.7 -> 1.2.11
Date: Sun, 04 May 2025 17:07:47 +0000
Message-ID: <403344.c2849318090@nixpkgs.nixlore.dev>
In-Reply-To: <403344@nixpkgs.nixlore.dev>
References: <403344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403344#issuecomment-2849318090
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403344`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14823374577

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403344-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q0ajsh88wwmx8plfxnr38rwvd6k27xjv-python3.12-netbox-plugin-dns-1.2.11 \
  /nix/store/xcyk5h596k5j8s19hzpiy3vad00wrxkz-python3.12-netbox-plugin-dns-1.2.11-dist \
  /nix/store/37yzqwvqcp0y11xsv8rh29l2n3vz7lw0-python3.13-netbox-plugin-dns-1.2.11 \
  /nix/store/g7v31d6vx26ywa5nmzsy13qfyydpyglb-python3.13-netbox-plugin-dns-1.2.11-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-403344-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fp32rw534jf3b71p6qqsix1nbn9gn89x-python3.12-netbox-plugin-dns-1.2.11 \
  /nix/store/k3ac61pvfrc5vbq2fbvnql7nsky52hip-python3.12-netbox-plugin-dns-1.2.11-dist \
  /nix/store/vhx7dpqiyrswf5fmlx6bf2vm63jzhx4l-python3.13-netbox-plugin-dns-1.2.11 \
  /nix/store/dgzdxy52c8axq7ghxhvdc85x7sl1sdqn-python3.13-netbox-plugin-dns-1.2.11-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.netbox-dns
- python312Packages.netbox-dns.dist
- python313Packages.netbox-dns
- python313Packages.netbox-dns.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.netbox-dns
- python312Packages.netbox-dns.dist
- python313Packages.netbox-dns
- python313Packages.netbox-dns.dist
