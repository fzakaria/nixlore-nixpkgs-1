From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutosvg: init at 0.0.7
Date: Sat, 31 May 2025 02:07:35 +0000
Message-ID: <410666.r2883100372@nixpkgs.nixlore.dev>
In-Reply-To: <410666@nixpkgs.nixlore.dev>
References: <410666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410666#pullrequestreview-2883100372
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Needed for newer PCSX2
- Optional for sdl3-ttf (disabled at https://github.com/NixOS/nixpkgs/blob/96ec055edbe5ee227f28cdbc3f1ddf1df5965102/pkgs/by-name/sd/sdl3-ttf/package.nix#L47)

files LGTM:
```
╭─pedrohlc at desktop in /home/pedrohlc/.cache/nixpkgs-review/pr-410666
╰─λ find results/plutosvg.dev-x86_64-linux/ -type f
results/plutosvg.dev-x86_64-linux/nix-support/propagated-build-inputs
results/plutosvg.dev-x86_64-linux/lib/cmake/plutosvg/plutosvgTargets-release.cmake
results/plutosvg.dev-x86_64-linux/lib/cmake/plutosvg/plutosvgConfigVersion.cmake
results/plutosvg.dev-x86_64-linux/lib/cmake/plutosvg/plutosvgConfig.cmake
results/plutosvg.dev-x86_64-linux/lib/cmake/plutosvg/plutosvgTargets.cmake
results/plutosvg.dev-x86_64-linux/lib/pkgconfig/plutosvg.pc
results/plutosvg.dev-x86_64-linux/include/plutosvg/plutosvg.h
results/plutosvg.dev-x86_64-linux/include/plutosvg/plutosvg-ft.h
╭─pedrohlc at desktop in /home/pedrohlc/.cache/nixpkgs-review/pr-410666
╰─λ find results/plutosvg-x86_64-linux/ -type f
results/plutosvg-x86_64-linux/lib/libplutosvg.so.0
``

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
