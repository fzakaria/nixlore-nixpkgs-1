From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.google-cloud-kms: 2.19.1 -> 2.19.2
Date: Wed, 01 Nov 2023 10:01:06 +0000
Message-ID: <264123.c1788697929@nixpkgs.nixlore.dev>
In-Reply-To: <264123@nixpkgs.nixlore.dev>
References: <264123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264123#issuecomment-1788697929
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 264123` at be0930ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python310Packages.dbt-bigquery
- python310Packages.dbt-bigquery.dist
- python310Packages.google-cloud-bigquery
- python310Packages.google-cloud-bigquery.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.google-cloud-bigquery
- python311Packages.google-cloud-bigquery.dist

  25 packages failed to build:

- baserow
- baserow.dist
- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.fuzzytm
- python310Packages.fuzzytm.dist
- python310Packages.ibis-framework <https://gist.github.com/natsukium/aec22051f9d3e83807b6c61daed05bd0>
- python310Packages.ibis-framework.dist <https://gist.github.com/natsukium/af60f49675a5b083aa2b7e929150f636>
- python310Packages.skrl <https://gist.github.com/natsukium/047c02cc5f75f461a7fc62309e076ab1>
- python310Packages.skrl.dist <https://gist.github.com/natsukium/7c26cfe73f61fdb8ba0f57d39b6c5168>
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.fuzzytm
- python311Packages.fuzzytm.dist
- python311Packages.ibis-framework <https://gist.github.com/natsukium/76c35ad7a29b7f69ab4497b36e56a591>
- python311Packages.ibis-framework.dist <https://gist.github.com/natsukium/aeb62d1ff20da34e610f5927f80bf983>
- python311Packages.skrl <https://gist.github.com/natsukium/af5b12fa5a086c0c6eae7863ab2b00ba>
- python311Packages.skrl.dist <https://gist.github.com/natsukium/9c58abf5e5e08112c5c17615d84d1272>
- snakemake <https://gist.github.com/natsukium/08103a224a5a169f265ea769347e6b0f>
- snakemake.dist <https://gist.github.com/natsukium/13df750dd22865abb21798bf288745b7>
- tandoor-recipes <https://gist.github.com/natsukium/1d605b85ebcb79ea5f65a60e546ebb45>

  137 packages built successfully:

- barman
- barman.dist
- moonraker
- mycli
- mycli.dist
- openai-full
- openai-full.dist
- pentestgpt
- pentestgpt.dist
- python310Packages.cloudpathlib
- python310Packages.cloudpathlib.dist
- python310Packages.django-storages
- python310Packages.django-storages.dist
- python310Packages.duckdb
- python310Packages.duckdb-engine
- python310Packages.duckdb-engine.dist
- python310Packages.duckdb.dist
- python310Packages.dvc-gs
- python310Packages.dvc-gs.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.filedepot
- python310Packages.filedepot.dist
- python310Packages.gcsfs
- python310Packages.gcsfs.dist
- python310Packages.gensim
- python310Packages.gensim.dist
- python310Packages.google-cloud-automl
- python310Packages.google-cloud-automl.dist
- python310Packages.google-cloud-kms
- python310Packages.google-cloud-kms.dist
- python310Packages.google-cloud-storage
- python310Packages.google-cloud-storage.dist
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.natasha
- python310Packages.natasha.dist
- python310Packages.navec
- python310Packages.navec.dist
- python310Packages.optuna
- python310Packages.optuna.dist
- python310Packages.pathy
- python310Packages.pathy.dist
- python310Packages.ray
- python310Packages.ray.dist
- python310Packages.slovnet
- python310Packages.slovnet.dist
- python310Packages.smart-open
- python310Packages.smart-open.dist
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.spacy-lookups-data
- python310Packages.spacy-lookups-data.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.sqlglot
- python310Packages.sqlglot.dist
- python310Packages.streaming-form-data
- python310Packages.streaming-form-data.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python310Packages.wandb
- python310Packages.wandb.dist
- python310Packages.weasel
- python310Packages.weasel.dist
- python311Packages.cloudpathlib
- python311Packages.cloudpathlib.dist
- python311Packages.django-storages
- python311Packages.django-storages.dist
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.duckdb.dist
- python311Packages.dvc-gs
- python311Packages.dvc-gs.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.filedepot
- python311Packages.filedepot.dist
- python311Packages.gcsfs
- python311Packages.gcsfs.dist
- python311Packages.gensim
- python311Packages.gensim.dist
- python311Packages.google-cloud-automl
- python311Packages.google-cloud-automl.dist
- python311Packages.google-cloud-kms
- python311Packages.google-cloud-kms.dist
- python311Packages.google-cloud-storage
- python311Packages.google-cloud-storage.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.langchain
- python311Packages.langchain.dist
- python311Packages.natasha
- python311Packages.natasha.dist
- python311Packages.navec
- python311Packages.navec.dist
- python311Packages.optuna
- python311Packages.optuna.dist
- python311Packages.pathy
- python311Packages.pathy.dist
- python311Packages.ray
- python311Packages.ray.dist
- python311Packages.slovnet
- python311Packages.slovnet.dist
- python311Packages.smart-open
- python311Packages.smart-open.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- python311Packages.streaming-form-data
- python311Packages.streaming-form-data.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.wandb
- python311Packages.wandb.dist
- python311Packages.weasel
- python311Packages.weasel.dist
- tts
- tts.dist
- wal_e
- wal_e.dist
