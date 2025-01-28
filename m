From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-injection-tester: init at dbcf85f
Date: Tue, 28 Jan 2025 12:20:43 +0000
Message-ID: <377489.c2618851094@nixpkgs.nixlore.dev>
In-Reply-To: <377489@nixpkgs.nixlore.dev>
References: <377489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377489#issuecomment-2618851094
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 377489`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/13009871963

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377489-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f5kj35s06946nvhd6c56sby9zkfdswr7-command-injection-tester-0.0.2-unstable-2024-04-28 \
  /nix/store/sc4j5gk63z8rkhv635lpsg2zzs7gjrj8-command-injection-tester-0.0.2-unstable-2024-04-28-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-377489-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1jygjlgszcq4x17mz9qyfn9yphijhlvs-command-injection-tester-0.0.2-unstable-2024-04-28 \
  /nix/store/cpxw07wbdmjldhjigli803z7dm0vz175-command-injection-tester-0.0.2-unstable-2024-04-28-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377489-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ixn1lrp5nswals282zvc81ynnicbqhhm-command-injection-tester-0.0.2-unstable-2024-04-28 \
  /nix/store/1mgmapjhnf78s6dyhnjq6ryiccsrsh4n-command-injection-tester-0.0.2-unstable-2024-04-28-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-377489-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/16vvwbh10q22afgpl00j6jag24vn0wqx-command-injection-tester-0.0.2-unstable-2024-04-28 \
  /nix/store/mxb6yrrylmxwi3j87yai6kwgvslq3jqi-command-injection-tester-0.0.2-unstable-2024-04-28-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- command-injection-tester
- command-injection-tester.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- command-injection-tester
- command-injection-tester.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- command-injection-tester
- command-injection-tester.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- command-injection-tester
- command-injection-tester.dist
