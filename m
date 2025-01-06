From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] various: remove code for macOS < 11
Date: Mon, 06 Jan 2025 14:13:07 +0000
Message-ID: <370995.c2573196025@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995#issuecomment-2573196025
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370995`

---
### `x86_64-darwin`

  :fast_forward: 46 packages marked as broken and skipped:

- khoj
- khoj.dist
- libretranslate
- libretranslate.dist
- libtensorflow
- libtensorflow.python
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.causal-conv1d
- python312Packages.causal-conv1d.dist
- python312Packages.cleanvision
- python312Packages.cleanvision.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python312Packages.ignite
- python312Packages.ignite.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.rlcard
- python312Packages.rlcard.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- rclip
- rclip.dist

  :x: 180 packages failed to build:

- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist ,beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc ,beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man ,beetsPackages.beets.man)
- errands
- fluent-bit
- fluent-bit.dev
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- lacus
- lacus.dist
- libfilezilla
- mokuro
- mokuro.dist
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- py-spy
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.attacut
- python312Packages.attacut.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dctorch
- python312Packages.dctorch.dist
- python312Packages.detectron2
- python312Packages.detectron2.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.ezyrb
- python312Packages.ezyrb.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.guidance
- python312Packages.guidance.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-program-openai.dist
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-question-gen-openai.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.monai
- python312Packages.monai.dist
- python312Packages.nianet
- python312Packages.nianet.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pydmd
- python312Packages.pydmd.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.spacy
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- unstructured-api
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  :white_check_mark: 265 packages built:

- backgroundremover
- backgroundremover.dist
- bada-bib
- bitcoin
- bitcoind
- citations
- dark-mode-notify
- dissent
- easyocr (python312Packages.easyocr)
- easyocr.dist (python312Packages.easyocr.dist)
- elastic
- fm
- folio
- freedv
- gdlv
- gnome-calculator
- gnome-text-editor
- groestlcoin
- groestlcoind
- gtksourceview5
- gtksourceview5.dev
- gtksourceview5.devdoc
- icon-library
- libspelling
- libspelling.dev
- libspelling.devdoc
- lxi-tools-gui
- mmex
- openai-whisper (python312Packages.openai-whisper)
- openai-whisper.dist (python312Packages.openai-whisper.dist)
- opensplat
- pianotrans
- pianotrans.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.apricot-select
- python312Packages.apricot-select.dist
- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.botorch
- python312Packages.botorch.dist
- python312Packages.captum
- python312Packages.captum.dist
- python312Packages.clean-fid
- python312Packages.clean-fid.dist
- python312Packages.clip
- python312Packages.clip-anytorch
- python312Packages.clip-anytorch.dist
- python312Packages.clip.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.facenet-pytorch
- python312Packages.facenet-pytorch.dist
- python312Packages.fairscale
- python312Packages.fairscale.dist
- python312Packages.fickling
- python312Packages.fickling.dist
- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.funsor
- python312Packages.funsor.dist
- python312Packages.fvcore
- python312Packages.fvcore.dist
- python312Packages.gpytorch
- python312Packages.gpytorch.dist
- python312Packages.grad-cam
- python312Packages.grad-cam.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.graphtage
- python312Packages.graphtage.dist
- python312Packages.hist
- python312Packages.hist.dist
- python312Packages.imagededup
- python312Packages.imagededup.dist
- python312Packages.invisible-watermark
- python312Packages.invisible-watermark.dist
- python312Packages.iopath
- python312Packages.iopath.dist
- python312Packages.islpy
- python312Packages.islpy.dist
- python312Packages.julius
- python312Packages.julius.dist
- python312Packages.kornia
- python312Packages.kornia.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.linear-operator
- python312Packages.linear-operator.dist
- python312Packages.lion-pytorch
- python312Packages.lion-pytorch.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.manifold3d
- python312Packages.manifold3d.dist
- python312Packages.monotonic-alignment-search
- python312Packages.monotonic-alignment-search.dist
- python312Packages.monty
- python312Packages.monty.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.nanobind
- python312Packages.nanobind.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.phonopy
- python312Packages.phonopy.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pyro-ppl
- python312Packages.pyro-ppl.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.pytorch-bench
- python312Packages.pytorch-bench.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- python312Packages.pytorch-msssim
- python312Packages.pytorch-msssim.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
- python312Packages.pytorch3d
- python312Packages.pytorch3d.dist
- python312Packages.resize-right
- python312Packages.resize-right.dist
- python312Packages.rising
- python312Packages.rising.dist
- python312Packages.roma
- python312Packages.roma.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.safetensors
- python312Packages.safetensors.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.shap
- python312Packages.shap.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.slicer
- python312Packages.slicer.dist
- python312Packages.snorkel
- python312Packages.snorkel.dist
- python312Packages.soxr
- python312Packages.soxr.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.tables
- python312Packages.tables.dist
- python312Packages.tensorboardx
- python312Packages.tensorboardx.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.test-tube
- python312Packages.test-tube.dist
- python312Packages.timm
- python312Packages.timm.dist
- python312Packages.torch (python312Packages.torch-no-triton ,python312Packages.torchWithoutCuda ,python312Packages.torchWithoutRocm)
- python312Packages.torch-geometric
- python312Packages.torch-geometric.dist
- python312Packages.torch.cxxdev (python312Packages.torch-no-triton.cxxdev ,python312Packages.torchWithoutCuda.cxxdev ,python312Packages.torchWithoutRocm.cxxdev)
- python312Packages.torch.dev (python312Packages.torch-no-triton.dev ,python312Packages.torchWithoutCuda.dev ,python312Packages.torchWithoutRocm.dev)
- python312Packages.torch.dist (python312Packages.torch-no-triton.dist ,python312Packages.torchWithoutCuda.dist ,python312Packages.torchWithoutRocm.dist)
- python312Packages.torch.lib (python312Packages.torch-no-triton.lib ,python312Packages.torchWithoutCuda.lib ,python312Packages.torchWithoutRocm.lib)
- python312Packages.torch-tb-profiler
- python312Packages.torch-tb-profiler.dist
- python312Packages.torchWithVulkan
- python312Packages.torchWithVulkan.cxxdev
- python312Packages.torchWithVulkan.dev
- python312Packages.torchWithVulkan.dist
- python312Packages.torchWithVulkan.lib
- python312Packages.torchbench
- python312Packages.torchbench.dist
- python312Packages.torchdiffeq
- python312Packages.torchdiffeq.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.torchmetrics
- python312Packages.torchmetrics.dist
- python312Packages.torchprofile
- python312Packages.torchprofile.dist
- python312Packages.torchsde
- python312Packages.torchsde.dist
- python312Packages.torchsummary
- python312Packages.torchsummary.dist
- python312Packages.torchtnt
- python312Packages.torchtnt.dist
- python312Packages.torchvision
- python312Packages.torchvision.dist
- python312Packages.trainer
- python312Packages.trainer.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.ttach
- python312Packages.ttach.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python312Packages.x-transformers
- python312Packages.x-transformers.dist
- python312Packages.xformers
- python312Packages.xformers.dist
- seabird
- snoop
- tocpdf
- tocpdf.dist
- tuba
- voicevox-engine
- voicevox-engine.dist
- webfontkitgenerator

`hydra-check` says all failures are pre‐existing on `nixpkgs-unstable` except for the following:
```
✔  kitty-0.38.1  2025-01-04  https://hydra.nixos.org/build/283947943
✔  lacus-1.10.0  2025-01-06  https://hydra.nixos.org/build/284310952
✔  private-gpt-0.5.0  2024-06-03  https://hydra.nixos.org/build/262039848
✔  python3.12-ax-platform-0.4.3  2025-01-06  https://hydra.nixos.org/build/284313405
✔  python3.12-lacuscore-1.12.7  2025-01-06  https://hydra.nixos.org/build/284311870
✔  python3.12-langchain-huggingface-0.1.2  2025-01-06  https://hydra.nixos.org/build/284311370
✔  python3.12-llama-index-agent-openai-0.2.5  2024-05-23  https://hydra.nixos.org/build/261157291
✔  python3.12-llama-index-core-0.10.36  2024-05-23  https://hydra.nixos.org/build/261158105
✔  python3.12-llama-index-embeddings-gemini-0.1.6  2024-05-25  https://hydra.nixos.org/build/261158286
✔  python3.12-llama-index-embeddings-google-0.1.5  2024-05-24  https://hydra.nixos.org/build/261164278
✔  python3.12-llama-index-embeddings-huggingface-0.2.0  2024-05-23  https://hydra.nixos.org/build/261162974
✔  python3.12-llama-index-embeddings-ollama-0.1.2  2024-05-24  https://hydra.nixos.org/build/261157020
✔  python3.12-llama-index-embeddings-openai-0.1.9  2024-05-23  https://hydra.nixos.org/build/261164836
✔  python3.12-llama-index-graph-stores-nebula-0.1.3  2024-05-24  https://hydra.nixos.org/build/261162825
✔  python3.12-llama-index-graph-stores-neo4j-0.1.4  2024-05-24  https://hydra.nixos.org/build/261158810
✔  python3.12-llama-index-graph-stores-neptune-0.1.3  2024-05-24  https://hydra.nixos.org/build/261166040
✔  python3.12-llama-index-indices-managed-llama-cloud-0.1.6  2024-05-23  https://hydra.nixos.org/build/261164680
✔  python3.12-llama-index-legacy-0.9.48  2024-05-23  https://hydra.nixos.org/build/261161272
✔  python3.12-llama-index-llms-ollama-0.1.4  2024-05-25  https://hydra.nixos.org/build/261163840
✔  python3.12-llama-index-llms-openai-0.1.19  2024-05-23  https://hydra.nixos.org/build/261162829
✔  python3.12-llama-index-llms-openai-like-0.1.3  2024-05-23  https://hydra.nixos.org/build/261163914
✔  python3.12-llama-index-multi-modal-llms-openai-0.1.6  2024-05-23  https://hydra.nixos.org/build/261157669
✔  python3.12-llama-index-program-openai-0.1.6  2024-05-23  https://hydra.nixos.org/build/261159588
✔  python3.12-llama-index-question-gen-openai-0.1.3  2024-05-23  https://hydra.nixos.org/build/261155455
✔  python3.12-llama-index-readers-database-0.1.4  2024-05-24  https://hydra.nixos.org/build/261165801
✔  python3.12-llama-index-readers-file-0.1.22  2024-05-23  https://hydra.nixos.org/build/261160800
✔  python3.12-llama-index-readers-json-0.1.5  2024-05-23  https://hydra.nixos.org/build/261160726
✔  python3.12-llama-index-readers-llama-parse-0.1.4  2024-05-23  https://hydra.nixos.org/build/261159304
✔  python3.12-llama-index-readers-s3-0.1.7  2024-05-23  https://hydra.nixos.org/build/261158708
✔  python3.12-llama-index-readers-twitter-0.1.3  2024-05-25  https://hydra.nixos.org/build/261165555
✔  python3.12-llama-index-readers-txtai-0.1.2  2024-05-24  https://hydra.nixos.org/build/261165201
✔  python3.12-llama-index-readers-weather-0.1.3  2024-05-23  https://hydra.nixos.org/build/261158284
✔  python3.12-llama-index-vector-stores-google-0.1.5  2024-05-25  https://hydra.nixos.org/build/261157659
✔  python3.12-llama-index-vector-stores-postgres-0.1.7  2024-05-24  https://hydra.nixos.org/build/261166341
✔  python3.12-llama-index-vector-stores-qdrant-0.2.8  2024-05-24  https://hydra.nixos.org/build/261166777
✔  python3.12-llama-parse-0.4.3  2024-05-23  https://hydra.nixos.org/build/261165720
✔  python3.12-markitdown-unstable-2024-12-18  2025-01-06  https://hydra.nixos.org/build/284315067
✔  python3.12-speechrecognition-3.12.0  2025-01-06  https://hydra.nixos.org/build/284313490
```
which seem to either be newly broken on `master` or a quirk of the community builder, since I can’t build them there either.
