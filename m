From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pillow-heif: 0.22.0 -> 1.1.0, cleanup, adopt
Date: Sat, 12 Jul 2025 12:46:13 +0000
Message-ID: <424448.c3065281502@nixpkgs.nixlore.dev>
In-Reply-To: <424448@nixpkgs.nixlore.dev>
References: <424448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424448#issuecomment-3065281502
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `x86_64-linux`

  :fast_forward: 8 packages with failed dependencies skipped:

- python312Packages.chart-studio

- python312Packages.pvextractor
- python312Packages.pvextractor.dist

- python313Packages.chart-studio

- python313Packages.pvextractor
- python313Packages.pvextractor.dist

- python312Packages.wagtail-modeladmin

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist

- python313Packages.wagtail-modeladmin

- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist

  :x: 6 packages failed to build due to pillow-heif:

- require register_avif_opener

- mealie
- mealie.dist

- explicit version guard <1.0 due to willow

- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist

  :x: 8 packages failed to build due to unrelated issues:

- AttributeError: 'str' object has no attribute 'stable_semver'

- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist

- TypeError: 'numpy.bool' object cannot be interpreted as an integer

- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist

  :white_check_mark: 10 packages built after retry:

- exo
- exo.dist
- hydrus
- hydrus.doc
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.torcheval
- python313Packages.torcheval.dist
