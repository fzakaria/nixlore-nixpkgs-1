From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: 4.4.0 -> 4.5.0
Date: Mon, 05 May 2025 23:14:28 +0000
Message-ID: <404318.c2852627029@nixpkgs.nixlore.dev>
In-Reply-To: <404318@nixpkgs.nixlore.dev>
References: <404318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404318#issuecomment-2852627029
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 404318`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/14848091905

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404318-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hbxs4vjvck32pm398mx86fgvnqranadq-eduvpn-client-4.5.0 \
  /nix/store/pih6dsdnl9q9w7fg8kb564n1w2h104b0-eduvpn-client-4.5.0-dist \
  /nix/store/704ykwxnzhz02xmakx8vkjq8rp21r0mp-libeduvpn-common-3.0.0 \
  /nix/store/9lvvpd4zzdyy3cz8jx2bks0wnmlwzaay-python3.12-eduvpn-common-3.0.0 \
  /nix/store/j78g1xkm0m7y5xr833y4vf3msasw0z48-python3.12-eduvpn-common-3.0.0-dist \
  /nix/store/37w2nbsfkfh2kr0q6d8y8819gkrckvyz-python3.13-eduvpn-common-3.0.0 \
  /nix/store/haiw1fx2mld817mb47kgy2v2ng6gh63m-python3.13-eduvpn-common-3.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-404318-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8x0j8gw1gghhr4pmcjfibni91ry4nhjs-eduvpn-client-4.5.0 \
  /nix/store/j5ggvx7azpwlcy84s7gvkp7mqs2xij9n-eduvpn-client-4.5.0-dist \
  /nix/store/c52f8qqdkrrdh5cx1nr98ddkd947ndaz-libeduvpn-common-3.0.0 \
  /nix/store/jk7b8hh7iapww4p5f62b72vz3vn6hzgc-python3.12-eduvpn-common-3.0.0 \
  /nix/store/xgp8sdrh7rig9ly9flk5r9xdbmc2qpy9-python3.12-eduvpn-common-3.0.0-dist \
  /nix/store/iyjc8ns8x0964jfzlzbdnhhgm98p86sw-python3.13-eduvpn-common-3.0.0 \
  /nix/store/y56jzypkjl9bw1rrnb9qwjlzcpqd9ahq-python3.13-eduvpn-common-3.0.0-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 7 packages built:

- eduvpn-client
- eduvpn-client.dist
- libeduvpn-common
- python312Packages.eduvpn-common
- python312Packages.eduvpn-common.dist
- python313Packages.eduvpn-common
- python313Packages.eduvpn-common.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 7 packages built:

- eduvpn-client
- eduvpn-client.dist
- libeduvpn-common
- python312Packages.eduvpn-common
- python312Packages.eduvpn-common.dist
- python313Packages.eduvpn-common
- python313Packages.eduvpn-common.dist
