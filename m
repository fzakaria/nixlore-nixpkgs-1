From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuicam: init at 0.0.2
Date: Thu, 30 Jan 2025 00:08:56 +0000
Message-ID: <377825.c2623214927@nixpkgs.nixlore.dev>
In-Reply-To: <377825@nixpkgs.nixlore.dev>
References: <377825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377825#issuecomment-2623214927
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377825`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13042798829

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377825-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9zyq3c83y78lxmlw6axqj7nsws1avcml-tuicam-0.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377825-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/if2qcwlka51hg8xb3byk0sjjy486rrrn-tuicam-0.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tuicam

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tuicam
