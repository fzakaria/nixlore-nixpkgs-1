From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mlflow: 2.11.3 -> 2.12.1
Date: Sat, 27 Apr 2024 10:39:04 +0000
Message-ID: <304824.c2080447328@nixpkgs.nixlore.dev>
In-Reply-To: <304824@nixpkgs.nixlore.dev>
References: <304824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304824#issuecomment-2080447328
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` shows no failures on Linux aarch64 and x86_64.

Result of `nixpkgs-review pr 304824` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- dbx
- dbx.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.mmengine
- python311Packages.mmengine.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist

  22 packages built:

- mlflow-server
- mlflow-server.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.mlflow
- python311Packages.mlflow.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.wandb
- python311Packages.wandb.dist

Result of `nixpkgs-review pr 304824` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- tts
- tts.dist

  10 packages failed to build:

- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.mmengine
- python311Packages.mmengine.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist

  28 packages built:

- dbx
- dbx.dist
- mlflow-server
- mlflow-server.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.mlflow
- python311Packages.mlflow.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.wandb
- python311Packages.wandb.dist
