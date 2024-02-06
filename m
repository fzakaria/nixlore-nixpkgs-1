From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] winePackages{unstable,staging}: 9.0 -> 9.2, cleanup
Date: Tue, 06 Feb 2024 11:07:15 +0000
Message-ID: <286580.c1929286122@nixpkgs.nixlore.dev>
In-Reply-To: <286580@nixpkgs.nixlore.dev>
References: <286580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286580#issuecomment-1929286122
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286580` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- wine64Packages.wayland
- wine64Packages.waylandFull
- wineWow64Packages.wayland
- wineWow64Packages.waylandFull

  14 packages built:

- wine64 (wine64Packages.full ,wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.minimal
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
- wineWow64Packages.base (wineWow64Packages.stable)
- wineWow64Packages.full (wineWow64Packages.stableFull)
- wineWow64Packages.minimal
- wineWow64Packages.staging
- wineWow64Packages.stagingFull
- wineWow64Packages.unstable
- wineWow64Packages.unstableFull
