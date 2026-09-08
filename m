From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: use DWARF exception handling for i686-w64-mingw32
Date: Tue, 08 Sep 2026 17:23:54 +0000
Message-ID: <367564.c5589138588@nixpkgs.nixlore.dev>
In-Reply-To: <367564@nixpkgs.nixlore.dev>
References: <367564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367564#issuecomment-5589138588
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367564 --tests`
Commit: `7bebe3e42a75848fba031fb6b363fa46c97393d4`

---
### `x86_64-linux`

  ⏩ 78 packages marked as broken and skipped:

- wine-staging.tests.wine.winePackages-full
- wine-staging.tests.wine.winePackages-base
- wine-staging.tests.wine.winePackages-minimal
- wine-wayland.tests.wine.winePackages-minimal
- wine-wayland.tests.wine.winePackages-base
- wine-staging.tests.wine.winePackages-unstable
- wine-staging.tests.wine.winePackages-staging
- wine-wayland.tests.wine.winePackages-full
- wine.tests.wine.winePackages-full
- wine-wayland.tests.wine.winePackages-staging
- wine.tests.wine.winePackages-staging
- wine-wayland.tests.wine.winePackages-unstable
- wine-staging.tests.wine.winePackages-wayland
- wine.tests.wine.winePackages-base
- wine-wayland.tests.wine.winePackages-wayland
- wine.tests.wine.winePackages-minimal
- wine.tests.wine.winePackages-unstable
- winePackages.base.tests.wine.winePackages-unstable
- winePackages.base.tests.wine.winePackages-base
- winePackages.full.tests.wine.winePackages-base
- wine.tests.wine.winePackages-wayland
- winePackages.base.tests.wine.winePackages-full
- winePackages.full.tests.wine.winePackages-staging
- winePackages.base.tests.wine.winePackages-minimal
- winePackages.full.tests.wine.winePackages-wayland
- winePackages.base.tests.wine.winePackages-staging
- winePackages.stable.tests.wine.winePackages-full
- winePackages.stable.tests.wine.winePackages-minimal
- winePackages.stable.tests.wine.winePackages-staging
- winePackages.base.tests.wine.winePackages-wayland
- winePackages.stable.tests.wine.winePackages-wayland
- winePackages.full.tests.wine.winePackages-full
- winePackages.stableFull.tests.wine.winePackages-full
- winePackages.full.tests.wine.winePackages-minimal
- winePackages.stable.tests.wine.winePackages-base
- winePackages.stableFull.tests.wine.winePackages-unstable
- winePackages.stableFull.tests.wine.winePackages-wayland
- winePackages.full.tests.wine.winePackages-unstable
- winePackages.staging.tests.wine.winePackages-base
- winePackages.stable.tests.wine.winePackages-unstable
- winePackages.staging.tests.wine.winePackages-staging
- winePackages.staging.tests.wine.winePackages-unstable
- winePackages.stableFull.tests.wine.winePackages-base
- winePackages.stagingFull.tests.wine.winePackages-base
- winePackages.stableFull.tests.wine.winePackages-minimal
- winePackages.stagingFull.tests.wine.winePackages-minimal
- winePackages.stableFull.tests.wine.winePackages-staging
- winePackages.stagingFull.tests.wine.winePackages-unstable
- winePackages.stagingFull.tests.wine.winePackages-wayland
- winePackages.unstable.tests.wine.winePackages-base
- winePackages.unstable.tests.wine.winePackages-full
- winePackages.unstable.tests.wine.winePackages-minimal
- winePackages.unstable.tests.wine.winePackages-staging
- winePackages.unstable.tests.wine.winePackages-unstable
- winePackages.unstable.tests.wine.winePackages-wayland
- winePackages.unstableFull.tests.wine.winePackages-base
- winePackages.unstableFull.tests.wine.winePackages-full
- winePackages.unstableFull.tests.wine.winePackages-minimal
- winePackages.unstableFull.tests.wine.winePackages-staging
- winePackages.unstableFull.tests.wine.winePackages-unstable
- winePackages.unstableFull.tests.wine.winePackages-wayland
- winePackages.wayland.tests.wine.winePackages-base
- winePackages.wayland.tests.wine.winePackages-full
- winePackages.wayland.tests.wine.winePackages-minimal
- winePackages.wayland.tests.wine.winePackages-staging
- winePackages.wayland.tests.wine.winePackages-unstable
- winePackages.wayland.tests.wine.winePackages-wayland
- winePackages.waylandFull.tests.wine.winePackages-base
- winePackages.waylandFull.tests.wine.winePackages-full
- winePackages.waylandFull.tests.wine.winePackages-minimal
- winePackages.waylandFull.tests.wine.winePackages-staging
- winePackages.waylandFull.tests.wine.winePackages-unstable
- winePackages.waylandFull.tests.wine.winePackages-wayland
- winePackages.staging.tests.wine.winePackages-minimal
- winePackages.staging.tests.wine.winePackages-full
- winePackages.staging.tests.wine.winePackages-wayland
- winePackages.stagingFull.tests.wine.winePackages-full
- winePackages.stagingFull.tests.wine.winePackages-staging

  ✅ 11 tests built:

- wineWow64Packages.base.tests.wine.winePackages-minimal (wineWow64Packages.full.tests.wine.winePackages-minimal, wineWow64Packages.minimal.tests.wine.winePackages-minimal, wineWow64Packages.stable.tests.wine.winePackages-minimal, wineWow64Packages.stableFull.tests.wine.winePackages-minimal, wineWow64Packages.staging.tests.wine.winePackages-minimal, wineWow64Packages.stagingFull.tests.wine.winePackages-minimal, wineWow64Packages.unstable.tests.wine.winePackages-minimal, wineWow64Packages.unstableFull.tests.wine.winePackages-minimal, wineWow64Packages.wayland.tests.wine.winePackages-minimal, wineWow64Packages.waylandFull.tests.wine.winePackages-minimal)
- wineWow64Packages.base.tests.wine.winePackages-base (wineWow64Packages.full.tests.wine.winePackages-base, wineWow64Packages.minimal.tests.wine.winePackages-base, wineWow64Packages.stable.tests.wine.winePackages-base, wineWow64Packages.staging.tests.wine.winePackages-base, wineWow64Packages.stableFull.tests.wine.winePackages-base, wineWow64Packages.stagingFull.tests.wine.winePackages-base, wineWow64Packages.unstable.tests.wine.winePackages-base, wineWow64Packages.unstableFull.tests.wine.winePackages-base, wineWow64Packages.wayland.tests.wine.winePackages-base, wineWow64Packages.waylandFull.tests.wine.winePackages-base)
- wineWow64Packages.base.tests.wine.winePackages-full (wineWow64Packages.full.tests.wine.winePackages-full, wineWow64Packages.minimal.tests.wine.winePackages-full, wineWow64Packages.stable.tests.wine.winePackages-full, wineWow64Packages.stableFull.tests.wine.winePackages-full, wineWow64Packages.staging.tests.wine.winePackages-full, wineWow64Packages.stagingFull.tests.wine.winePackages-full, wineWow64Packages.unstable.tests.wine.winePackages-full, wineWow64Packages.unstableFull.tests.wine.winePackages-full, wineWow64Packages.wayland.tests.wine.winePackages-full, wineWow64Packages.waylandFull.tests.wine.winePackages-full)
- wineWow64Packages.base.tests.wine.winePackages-unstable (wineWow64Packages.full.tests.wine.winePackages-unstable, wineWow64Packages.minimal.tests.wine.winePackages-unstable, wineWow64Packages.stable.tests.wine.winePackages-unstable, wineWow64Packages.stableFull.tests.wine.winePackages-unstable, wineWow64Packages.staging.tests.wine.winePackages-unstable, wineWow64Packages.stagingFull.tests.wine.winePackages-unstable, wineWow64Packages.unstable.tests.wine.winePackages-unstable, wineWow64Packages.unstableFull.tests.wine.winePackages-unstable, wineWow64Packages.wayland.tests.wine.winePackages-unstable, wineWow64Packages.waylandFull.tests.wine.winePackages-unstable)
- wineWow64Packages.base.tests.wine.winePackages-staging (wineWow64Packages.full.tests.wine.winePackages-staging, wineWow64Packages.minimal.tests.wine.winePackages-staging, wineWow64Packages.stable.tests.wine.winePackages-staging, wineWow64Packages.stableFull.tests.wine.winePackages-staging, wineWow64Packages.staging.tests.wine.winePackages-staging, wineWow64Packages.stagingFull.tests.wine.winePackages-staging, wineWow64Packages.unstable.tests.wine.winePackages-staging, wineWow64Packages.unstableFull.tests.wine.winePackages-staging, wineWow64Packages.wayland.tests.wine.winePackages-staging, wineWow64Packages.waylandFull.tests.wine.winePackages-staging)
- wineWow64Packages.base.tests.wine.winePackages-wayland (wineWow64Packages.full.tests.wine.winePackages-wayland, wineWow64Packages.minimal.tests.wine.winePackages-wayland, wineWow64Packages.stable.tests.wine.winePackages-wayland, wineWow64Packages.stableFull.tests.wine.winePackages-wayland, wineWow64Packages.staging.tests.wine.winePackages-wayland, wineWow64Packages.stagingFull.tests.wine.winePackages-wayland, wineWow64Packages.unstable.tests.wine.winePackages-wayland, wineWow64Packages.unstableFull.tests.wine.winePackages-wayland, wineWow64Packages.wayland.tests.wine.winePackages-wayland, wineWow64Packages.waylandFull.tests.wine.winePackages-wayland)
- wineWow64Packages.base.tests.wine.wineWow64Packages-minimal (wineWow64Packages.full.tests.wine.wineWow64Packages-minimal, wineWow64Packages.minimal.tests.wine.wineWow64Packages-minimal, wineWow64Packages.stable.tests.wine.wineWow64Packages-minimal, wineWow64Packages.stableFull.tests.wine.wineWow64Packages-minimal, wineWow64Packages.staging.tests.wine.wineWow64Packages-minimal, wineWow64Packages.stagingFull.tests.wine.wineWow64Packages-minimal, wineWow64Packages.unstable.tests.wine.wineWow64Packages-minimal, wineWow64Packages.unstableFull.tests.wine.wineWow64Packages-minimal, wineWow64Packages.wayland.tests.wine.wineWow64Packages-minimal, wineWow64Packages.waylandFull.tests.wine.wineWow64Packages-minimal)
- wineWow64Packages.base.tests.wine.wineWow64Packages-full (wineWow64Packages.full.tests.wine.wineWow64Packages-full, wineWow64Packages.minimal.tests.wine.wineWow64Packages-full, wineWow64Packages.stable.tests.wine.wineWow64Packages-full, wineWow64Packages.stableFull.tests.wine.wineWow64Packages-full, wineWow64Packages.staging.tests.wine.wineWow64Packages-full, wineWow64Packages.stagingFull.tests.wine.wineWow64Packages-full, wineWow64Packages.unstable.tests.wine.wineWow64Packages-full, wineWow64Packages.unstableFull.tests.wine.wineWow64Packages-full, wineWow64Packages.wayland.tests.wine.wineWow64Packages-full, wineWow64Packages.waylandFull.tests.wine.wineWow64Packages-full)
- wineWow64Packages.base.tests.wine.wineWow64Packages-unstable (wineWow64Packages.full.tests.wine.wineWow64Packages-unstable, wineWow64Packages.minimal.tests.wine.wineWow64Packages-unstable, wineWow64Packages.stable.tests.wine.wineWow64Packages-unstable, wineWow64Packages.stableFull.tests.wine.wineWow64Packages-unstable, wineWow64Packages.staging.tests.wine.wineWow64Packages-unstable, wineWow64Packages.stagingFull.tests.wine.wineWow64Packages-unstable, wineWow64Packages.unstable.tests.wine.wineWow64Packages-unstable, wineWow64Packages.unstableFull.tests.wine.wineWow64Packages-unstable, wineWow64Packages.wayland.tests.wine.wineWow64Packages-unstable, wineWow64Packages.waylandFull.tests.wine.wineWow64Packages-unstable)
- wineWow64Packages.base.tests.wine.wineWow64Packages-staging (wineWow64Packages.full.tests.wine.wineWow64Packages-staging, wineWow64Packages.minimal.tests.wine.wineWow64Packages-staging, wineWow64Packages.stable.tests.wine.wineWow64Packages-staging, wineWow64Packages.stableFull.tests.wine.wineWow64Packages-staging, wineWow64Packages.staging.tests.wine.wineWow64Packages-staging, wineWow64Packages.stagingFull.tests.wine.wineWow64Packages-staging, wineWow64Packages.unstable.tests.wine.wineWow64Packages-staging, wineWow64Packages.unstableFull.tests.wine.wineWow64Packages-staging, wineWow64Packages.wayland.tests.wine.wineWow64Packages-staging, wineWow64Packages.waylandFull.tests.wine.wineWow64Packages-staging)
- wineWow64Packages.base.tests.wine.wineWow64Packages-base (wineWow64Packages.full.tests.wine.wineWow64Packages-base, wineWow64Packages.minimal.tests.wine.wineWow64Packages-base, wineWow64Packages.stable.tests.wine.wineWow64Packages-base, wineWow64Packages.stableFull.tests.wine.wineWow64Packages-base, wineWow64Packages.staging.tests.wine.wineWow64Packages-base, wineWow64Packages.stagingFull.tests.wine.wineWow64Packages-base, wineWow64Packages.unstable.tests.wine.wineWow64Packages-base, wineWow64Packages.unstableFull.tests.wine.wineWow64Packages-base, wineWow64Packages.wayland.tests.wine.wineWow64Packages-base, wineWow64Packages.waylandFull.tests.wine.wineWow64Packages-base)

  ✅ 35 packages built:

- dxvk
- lmms-full
- iscc
- exactaudiocopy
- opentrack
- synthesia
- ankama-launcher
- vkd3d-proton
- slushload
- winbox3
- wine (winePackages.full, winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- pipelight
- q4wine
- vkd3d
- vtfedit
- playonlinux
- wine-wayland (winePackages.waylandFull)
- winePackages.base (winePackages.stable)
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- winePackages.wayland
- wineWow64Packages.base (wineWow64Packages.stable)
- wineWow64Packages.full (wineWow64Packages.stableFull)
- wineWow64Packages.minimal
- wineWow64Packages.staging
- wineWow64Packages.stagingFull
- wineWow64Packages.unstable
- wineWow64Packages.unstableFull
- wineWow64Packages.wayland
- wineWow64Packages.waylandFull
- yabridge
- yabridgectl
- wineasio
