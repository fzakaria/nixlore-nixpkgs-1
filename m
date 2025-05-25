From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneDNN: 3.7.3 -> 3.8
Date: Sun, 25 May 2025 22:56:20 +0000
Message-ID: <405861.c2908137269@nixpkgs.nixlore.dev>
In-Reply-To: <405861@nixpkgs.nixlore.dev>
References: <405861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405861#issuecomment-2908137269
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405861`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- khoj
- khoj.dist
- piper-train
- piper-train.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 8 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.vllm
- python313Packages.vllm.dist

  :white_check_mark: 230 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- deface
- deface.dist
- docling (python312Packages.docling)
- docling-serve (python312Packages.docling-serve)
- docling-serve.dist (python312Packages.docling-serve.dist)
- docling.dist (python312Packages.docling.dist)
- exo
- exo.dist
- frigate
- immich-machine-learning
- immich-machine-learning.dist
- lacus
- lacus.dist
- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- magika (python312Packages.magika)
- magika.dist (python312Packages.magika.dist)
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- oneDNN
- oneDNN.dev
- oneDNN.doc
- open-webui
- open-webui.dist
- openseeface
- owocr
- owocr.dist
- private-gpt
- private-gpt.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.brax
- python312Packages.brax.dist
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
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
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
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gliner
- python312Packages.gliner.dist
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
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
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
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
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
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- whisperx (python312Packages.whisperx)
- whisperx.dist (python312Packages.whisperx.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.docling
- python313Packages.docling-serve
- python313Packages.docling-serve.dist
- python313Packages.docling.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.libretranslate
- python313Packages.libretranslate.dist
- python313Packages.magika
- python313Packages.magika.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.whisperx
- python313Packages.whisperx.dist
- rembg
- rembg.dist
- seagoat
- seagoat.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
