From: "soulwhisper" <soulwhisper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: FAILED tests/test_test_fixtures.py
Date: Tue, 01 Apr 2025 02:47:55 +0000
Message-ID: <394862.c2767915027@nixpkgs.nixlore.dev>
In-Reply-To: <394862@nixpkgs.nixlore.dev>
References: <394862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394862#issuecomment-2767915027
X-GitHub-Login: soulwhisper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my `flake.lock` today. This bug disappear.

```shell
Flake lock file updates:
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/c570c1f5304493cafe133b8d843c7c1c4a10d3a6?narHash=sha256-tpJsHMUPEhEnzySoQxx7%2BkA%2BKUtgWqvlcUBqROYNNt0%3D' (2025-03-29)
  → 'github:nixos/nixpkgs/7ffe0edc685f14b8c635e3d6591b0bbb97365e6c?narHash=sha256-sOos1jZGKmT6xxPvxGQyPTApOunXvScV4lNjBCXd/CI%3D' (2025-03-30)
• Updated input 'nixpkgs-unstable':
    'github:nixos/nixpkgs/eb0e0f21f15c559d2ac7633dc81d079d1caf5f5f?narHash=sha256-ArWLUgRm1tKHiqlhnymyVqi5kLNCK5ghvm06mfCl4QY%3D' (2025-03-29)
  → 'github:nixos/nixpkgs/63158b9cbb6ec93d26255871c447b0f01da81619?narHash=sha256-FurMxmjEEqEMld11eX2vgfAx0Rz0JhoFm8UgxbfCZa8%3D' (2025-03-30) 
```
