From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2024.9.27 -> 2024.10.7
Date: Tue, 08 Oct 2024 11:22:31 +0000
Message-ID: <347247.c2399574711@nixpkgs.nixlore.dev>
In-Reply-To: <347247@nixpkgs.nixlore.dev>
References: <347247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347247#issuecomment-2399574711
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 347247` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  99 packages marked as broken and skipped:

- mpc-qt
- python311Packages.cltk
- python311Packages.cltk.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.llama-index
- python311Packages.llama-index-agent-openai
- python311Packages.llama-index-agent-openai.dist
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-core
- python311Packages.llama-index-core.dist
- python311Packages.llama-index-embeddings-gemini
- python311Packages.llama-index-embeddings-gemini.dist
- python311Packages.llama-index-embeddings-google
- python311Packages.llama-index-embeddings-google.dist
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-huggingface.dist
- python311Packages.llama-index-embeddings-ollama
- python311Packages.llama-index-embeddings-ollama.dist
- python311Packages.llama-index-embeddings-openai
- python311Packages.llama-index-embeddings-openai.dist
- python311Packages.llama-index-graph-stores-nebula
- python311Packages.llama-index-graph-stores-nebula.dist
- python311Packages.llama-index-graph-stores-neo4j
- python311Packages.llama-index-graph-stores-neo4j.dist
- python311Packages.llama-index-graph-stores-neptune
- python311Packages.llama-index-graph-stores-neptune.dist
- python311Packages.llama-index-indices-managed-llama-cloud
- python311Packages.llama-index-indices-managed-llama-cloud.dist
- python311Packages.llama-index-legacy
- python311Packages.llama-index-legacy.dist
- python311Packages.llama-index-llms-ollama
- python311Packages.llama-index-llms-ollama.dist
- python311Packages.llama-index-llms-openai
- python311Packages.llama-index-llms-openai-like
- python311Packages.llama-index-llms-openai-like.dist
- python311Packages.llama-index-llms-openai.dist
- python311Packages.llama-index-multi-modal-llms-openai
- python311Packages.llama-index-multi-modal-llms-openai.dist
- python311Packages.llama-index-program-openai
- python311Packages.llama-index-program-openai.dist
- python311Packages.llama-index-question-gen-openai
- python311Packages.llama-index-question-gen-openai.dist
- python311Packages.llama-index-readers-database
- python311Packages.llama-index-readers-database.dist
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-json
- python311Packages.llama-index-readers-json.dist
- python311Packages.llama-index-readers-llama-parse
- python311Packages.llama-index-readers-llama-parse.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index-readers-twitter
- python311Packages.llama-index-readers-twitter.dist
- python311Packages.llama-index-readers-txtai
- python311Packages.llama-index-readers-txtai.dist
- python311Packages.llama-index-readers-weather
- python311Packages.llama-index-readers-weather.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index-vector-stores-google
- python311Packages.llama-index-vector-stores-google.dist
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.llama-index-vector-stores-qdrant.dist
- python311Packages.llama-index.dist
- python311Packages.llama-parse
- python311Packages.llama-parse.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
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
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python311Packages.wandb
- python311Packages.wandb.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- tts
- tts.dist

  2 packages failed to build:

- hydrus
- hydrus.doc

  73 packages built:

- ani-cli
- backgroundremover
- backgroundremover.dist
- botamusique
- catt
- catt.dist
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- invidtui
- klipperscreen
- moodle-dl
- moodle-dl.dist
- mopidy-youtube
- mopidy-youtube.dist
- mov-cli
- mov-cli.dist
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pipe-viewer
- pipe-viewer.devdoc
- plex-media-player
- python311Packages.moviepy
- python311Packages.moviepy.dist
- python311Packages.mpv
- python311Packages.mpv.dist
- python311Packages.tubeup
- python311Packages.tubeup.dist
- python311Packages.yark
- python311Packages.yark.dist
- python311Packages.yt-dlp
- python311Packages.yt-dlp-light
- python311Packages.yt-dlp-light.dist
- python311Packages.yt-dlp.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.tubeup
- python312Packages.tubeup.dist
- python312Packages.yark
- python312Packages.yark.dist
- yt-dlp (python312Packages.yt-dlp)
- yt-dlp-light (python312Packages.yt-dlp-light)
- yt-dlp-light.dist (python312Packages.yt-dlp-light.dist)
- yt-dlp.dist (python312Packages.yt-dlp.dist)
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- tomato-c
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
