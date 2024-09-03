From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spyder: 5.5.6 -> 6.0.0
Date: Tue, 03 Sep 2024 07:05:12 +0000
Message-ID: <339189.c2325754451@nixpkgs.nixlore.dev>
In-Reply-To: <339189@nixpkgs.nixlore.dev>
References: <339189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339189#issuecomment-2325754451
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 339189` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.orange3
- python311Packages.orange3.dist
- python312Packages.orange3
- python312Packages.orange3.dist

  23 packages built:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- python311Packages.napari
- python311Packages.napari-console
- python311Packages.napari-console.dist
- python311Packages.napari.dist
- python311Packages.qtconsole
- python311Packages.qtconsole.dist
- python311Packages.spyder
- python311Packages.spyder-kernels
- python311Packages.spyder-kernels.dist
- python311Packages.spyder.dist
- python312Packages.napari-console
- python312Packages.napari-console.dist
- python312Packages.qtconsole
- python312Packages.qtconsole.dist
- spyder (python312Packages.spyder)
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
- spyder.dist (python312Packages.spyder.dist)
