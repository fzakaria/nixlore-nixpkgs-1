From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.2 (fixed nix build)
Date: Wed, 23 Apr 2025 18:36:08 +0000
Message-ID: <401156.c2825177545@nixpkgs.nixlore.dev>
In-Reply-To: <401156@nixpkgs.nixlore.dev>
References: <401156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401156#issuecomment-2825177545
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is fixed, I can confirm
```
Version 32911 -> 32912:
  libblake3: 1.8.0 → 1.8.2, +23.0 KiB
  nixos-system-a7: 25.05.20250423.042b910 → 25.05.20250423.6fc2f2e
  tbb: ∅ → 2021.11.0, +1935.9 KiB
<<< /run/booted-system
>>> /run/current-system
```
