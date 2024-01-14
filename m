From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: fix build
Date: Sun, 14 Jan 2024 23:29:34 +0000
Message-ID: <280986.c1891110212@nixpkgs.nixlore.dev>
In-Reply-To: <280986@nixpkgs.nixlore.dev>
References: <280986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280986#issuecomment-1891110212
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280986` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- tts
- tts.dist

  8 packages built:

- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.wandb
- python311Packages.wandb.dist
