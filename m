From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bilibili-api-python: 17.2.0 -> 17.2.1
Date: Wed, 25 Jun 2025 11:22:49 +0000
Message-ID: <419844.c3004414327@nixpkgs.nixlore.dev>
In-Reply-To: <419844@nixpkgs.nixlore.dev>
References: <419844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419844#issuecomment-3004414327
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419844`

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/15874908867

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419844-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/lg0wdjdxfibfn6hific9cidbyd038nny-python3.12-bilibili-api-python-17.2.1 \
  /nix/store/wf6hq6q2bm74s2n22h50p27xh525byr5-python3.12-bilibili-api-python-17.2.1-dist \
  /nix/store/7hymagqv5crnlryxdialflhargjbpbvi-python3.13-bilibili-api-python-17.2.1 \
  /nix/store/h04ka6mflfsxv7hl7swm9z9qchp8mr6a-python3.13-bilibili-api-python-17.2.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419844-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/wv0ss0sv2a1axb2v8whrjxl5md0db4i3-python3.12-bilibili-api-python-17.2.1 \
  /nix/store/7x19k6gdjz900wdmimfwg06agjcz7j6a-python3.12-bilibili-api-python-17.2.1-dist \
  /nix/store/srz2qm98sdqapidvvpgyjl3lfw65yy2z-python3.13-bilibili-api-python-17.2.1 \
  /nix/store/vmicdd44k6s6bc1r0bwm1v9x3mrsh36r-python3.13-bilibili-api-python-17.2.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419844-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/y530zj9digbk8gv0036fsvgzbr2k7r9w-python3.12-bilibili-api-python-17.2.1 \
  /nix/store/0i8c60d5aw786dxnfikqc5gdsvsmn6x1-python3.12-bilibili-api-python-17.2.1-dist \
  /nix/store/rp3kpbdazavmi2rldrh6zqj8wvf95q63-python3.13-bilibili-api-python-17.2.1 \
  /nix/store/m00xv68klgx97rx59av9d795fpsam8wy-python3.13-bilibili-api-python-17.2.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419844-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://moraxyc.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  moraxyc.cachix.org-1:p00BlzhjSZq23aXYuzeUF2uXdE8ikh6tq9aV1seenhQ=
  ' \
  /nix/store/1jajdbagfdx22zzjfjhmkabh4rgqjk6x-python3.12-bilibili-api-python-17.2.1 \
  /nix/store/6jagkzwjbd32jflskijk04ggyq1yi4v4-python3.12-bilibili-api-python-17.2.1-dist \
  /nix/store/c19rzcf1pvhbn64bp96rid3mif9zk4ws-python3.13-bilibili-api-python-17.2.1 \
  /nix/store/g3ympzswqvacv5bvs445p0fpgway9f6c-python3.13-bilibili-api-python-17.2.1-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist
