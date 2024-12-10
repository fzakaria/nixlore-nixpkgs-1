From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.22.10 -> 1.22.11
Date: Tue, 10 Dec 2024 21:07:10 +0000
Message-ID: <362146.c2532893139@nixpkgs.nixlore.dev>
In-Reply-To: <362146@nixpkgs.nixlore.dev>
References: <362146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362146#issuecomment-2532893139
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362146`

---
### `aarch64-darwin`

  :fast_forward: 9 packages marked as broken and skipped:

- bitwig-studio
- bitwig-studio5
- mihomo-party
- python311Packages.proton-vpn-network-manager
- python311Packages.proton-vpn-network-manager.dist
- python312Packages.proton-vpn-network-manager
- python312Packages.proton-vpn-network-manager.dist
- tests.buildFHSEnv.liblzma
- tests.buildFHSEnv.libtinfo

  :x: 3 packages failed to build:

- sslmate-agent
- tests.auto-patchelf-hook.withStructuredAttrs
- tests.auto-patchelf-hook.withoutStructuredAttrs

  :white_check_mark: 9 packages built:

- apkg
- apkg.dist
- bdf2psf
- cargo-deb
- debian-devscripts
- dpkg
- gohufont
- unifi
- uw-ttyp0
