From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.shiboken2: reverse dependencies have to use python312
Date: Mon, 16 Jun 2025 20:33:53 +0000
Message-ID: <417345.c2978041849@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345#issuecomment-2978041849
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/ee930f9755f58096ac6e8ca94a1887e0534e2d81/pkgs/development/python-modules/napari/default.nix#L23
napari/napari-npe2 also depend on shiboken2 via shiboken2 -> pyside2 -> magicgui
Those probably need similar treatment. However, napari is `buildPythonPackage` for whatever reason...
