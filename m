From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.13.14 -> 0.13.15
Date: Thu, 15 May 2025 20:17:18 +0000
Message-ID: <405433.c2884958221@nixpkgs.nixlore.dev>
In-Reply-To: <405433@nixpkgs.nixlore.dev>
References: <405433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405433#issuecomment-2884958221
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405433`

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/15054289164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405433-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/73kl0cbqhs7q446c0c7yncp0kp64b458-scli-0.7.5 \
  /nix/store/5h2wl7q8xshyybqn41bxn0b9ma51v3jd-signal-cli-0.13.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-405433-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/fd4023iah7shrw30wmjxhlwn207lam54-scli-0.7.5 \
  /nix/store/s8qgz7yaxcjsb3q2l5visyfrgafynh93-signal-cli-0.13.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-405433-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/sx1wb2nfkznbdz817mr90r7p6rfb0zz5-scli-0.7.5 \
  /nix/store/3dhba5y3c9vlq8mpbbjbvvwq3yfr9mfx-signal-cli-0.13.15
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- scli
- signal-cli

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- scli
- signal-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- scli
- signal-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- scli
- signal-cli
