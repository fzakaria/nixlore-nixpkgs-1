From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us on nix-os unstable won't launch and maxes out system memory usage
Date: Mon, 06 Jan 2025 16:45:15 +0000
Message-ID: <371488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371488
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Launching zoom-us from nixos-unstable maxes out RAM usage on the system and also won't load. It was working fine a few days ago but suddenly, after a recent update, it no longer launches.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Fully update nixos-unstable
2. Launch zoom-us unstable
3. Prepare for system lockup.

## Expected behaviour

The app should launch and be usable as it always has.

## Screenshots

![Screenshot_20250106_084237-1](https://github.com/user-attachments/assets/fef35f16-5c85-4196-ab3d-a58099fa3f5b)


## Notify maintainers

@danbst 
@tadfisher

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371488
