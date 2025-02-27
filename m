From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: Add support for openvino execution provider
Date: Thu, 27 Feb 2025 01:10:45 +0000
Message-ID: <380543.c2686557625@nixpkgs.nixlore.dev>
In-Reply-To: <380543@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543#issuecomment-2686557625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380543`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 13 packages failed to build:

- ieda
- immich-machine-learning
- immich-machine-learning.dist
- magika (python312Packages.magika)
- magika.dist (python312Packages.magika.dist)
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- seagoat
- seagoat.dist

  :white_check_mark: 154 packages built:

- aitrack
- calibre
- deface
- deface.dist
- docling (python312Packages.docling)
- docling.dist (python312Packages.docling.dist)
- envision
- exo
- exo.dist
- lacus
- lacus.dist
- livecaptions
- local-ai
- maa-assistant-arknights
- maa-cli
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- monado
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- open-webui
- open-webui.dist
- openseeface
- piper-phonemize
- piper-tts
- private-gpt
- private-gpt.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.docling
- python313Packages.docling.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.magika
- python313Packages.magika.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- unbook
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wivrn
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---
### `aarch64-linux`

  :fast_forward: 38 packages marked as broken and skipped:

- deface
- deface.dist
- magika
- magika.dist
- private-gpt
- private-gpt.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.magika
- python312Packages.magika.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treex
- python312Packages.treex.dist
- python313Packages.magika
- python313Packages.magika.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- seagoat
- seagoat.dist

  :x: 34 packages failed to build:

- ieda
- lacus
- lacus.dist
- local-ai
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist

  :white_check_mark: 81 packages built:

- aitrack
- calibre
- envision
- immich-machine-learning
- immich-machine-learning.dist
- livecaptions
- maa-assistant-arknights
- maa-cli
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- monado
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- openseeface
- piper-phonemize
- piper-tts
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- unbook
- wivrn
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
