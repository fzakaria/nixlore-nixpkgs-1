From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.8.8 -> 0.8.10
Date: Thu, 12 Jun 2025 07:01:26 +0000
Message-ID: <416055.c2965367251@nixpkgs.nixlore.dev>
In-Reply-To: <416055@nixpkgs.nixlore.dev>
References: <416055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416055#issuecomment-2965367251
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 416055`

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/15603694950

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-416055-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/rr1gcx7grr6pyk9zbjnhq4vwfzm0cy0h-jjui-0.8.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-416055-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/81fmf5dqwlcbccradjl2bcpf84b1dw0m-jjui-0.8.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-416055-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/16g8p6g05bmljq0m8gqpcyaj8c9a88zy-jjui-0.8.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-416055-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/k7q984cz38qylwliiw5s1m32nzpljk5n-jjui-0.8.10
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jjui
