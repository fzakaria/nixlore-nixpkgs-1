From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmypaint: fix cross compilation, set strictDeps
Date: Sun, 22 Dec 2024 07:59:20 +0000
Message-ID: <367158.r2519568731@nixpkgs.nixlore.dev>
In-Reply-To: <367158@nixpkgs.nixlore.dev>
References: <367158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367158#pullrequestreview-2519568731
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367158`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer
- opentoonz

  :x: 1 package failed to build:

- mypaint

  :white_check_mark: 18 packages built:

- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gap
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- krita
- krita-plugin-gmic
- libmypaint
- libmypaint.dev
- toppler

mypaint is already broken https://hydra.nixos.org/build/269534324

`pkgsCross.aarch64-multiplatform.libmypaint` builds now

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
