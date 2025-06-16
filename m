From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.shiboken2: reverse dependencies have to use python312
Date: Mon, 16 Jun 2025 21:21:38 +0000
Message-ID: <417345.c2978188824@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345#issuecomment-2978188824
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the 3.13 rev deps of shiboken2 (which of course all fail):

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python313Packages.magicgui
- python313Packages.magicgui.dist
- python313Packages.napari-npe2
- python313Packages.napari-npe2.dist
- python313Packages.pyside2
- python313Packages.pyside2-tools
- python313Packages.shiboken2
