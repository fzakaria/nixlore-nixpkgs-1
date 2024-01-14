From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.bokeh: 3.3.2 -> 3.3.3
Date: Sun, 14 Jan 2024 02:58:47 +0000
Message-ID: <280782.c1890830898@nixpkgs.nixlore.dev>
In-Reply-To: <280782@nixpkgs.nixlore.dev>
References: <280782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280782#issuecomment-1890830898
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280782` at 83bf1923 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- tts

  10 packages failed to build:

- python311Packages.fastai
- python311Packages.intake <https://gist.github.com/natsukium/e112b8acb63d537456f57c0cd83f4649>
- python311Packages.k-diffusion
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.wandb <https://gist.github.com/natsukium/597ec4ae43b71e56fd632ea969743614>

  9 packages built successfully:

- python311Packages.bokeh
- python311Packages.datashader
- python311Packages.holoviews
- python311Packages.hvplot
- python311Packages.livelossplot
- python311Packages.nbsmoke
- python311Packages.panel
- python312Packages.bokeh
- python312Packages.livelossplot

--------

Result of `nixpkgs-review pr 280782` at 83bf1923 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- python311Packages.arviz
- python311Packages.bambi
- python311Packages.dalle-mini
- python311Packages.fastai
- python311Packages.intake <https://gist.github.com/natsukium/736c07e3e9202b694aeb9846fad17e75>
- python311Packages.k-diffusion
- python311Packages.pymc
- python311Packages.skrl
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.wandb <https://gist.github.com/natsukium/f5a6815b347d35115cf831126f54b0a3>
- tts

  8 packages built successfully:

- python311Packages.bokeh
- python311Packages.datashader
- python311Packages.holoviews
- python311Packages.hvplot
- python311Packages.livelossplot
- python311Packages.nbsmoke
- python311Packages.panel
- python312Packages.bokeh
