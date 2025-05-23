From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.onnx: 1.17.0 -> 1.18.0
Date: Fri, 23 May 2025 17:07:59 +0000
Message-ID: <410199.c2905174106@nixpkgs.nixlore.dev>
In-Reply-To: <410199@nixpkgs.nixlore.dev>
References: <410199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410199#issuecomment-2905174106
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410199`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- khoj
- khoj.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 20 packages failed to build:

- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.onnxslim
- python312Packages.onnxslim.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist

  :white_check_mark: 140 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- deface
- deface.dist
- exo
- exo.dist
- immich-machine-learning
- immich-machine-learning.dist
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.brax
- python312Packages.brax.dist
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
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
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
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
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
- python312Packages.sparsezoo
- python312Packages.sparsezoo.dist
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
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.onnx
- python313Packages.onnx.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- unstructured-api
- vectorcode
- vectorcode.dist

---
### `aarch64-linux`

  :fast_forward: 18 packages marked as broken and skipped:

- deface
- deface.dist
- khoj
- khoj.dist
- private-gpt
- private-gpt.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.treex
- python312Packages.treex.dist
- vectorcode
- vectorcode.dist

  :x: 20 packages failed to build:

- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.onnxslim
- python312Packages.onnxslim.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist

  :white_check_mark: 118 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- immich-machine-learning
- immich-machine-learning.dist
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.brax
- python312Packages.brax.dist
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
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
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
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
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
- python312Packages.sparsezoo
- python312Packages.sparsezoo.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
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
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.onnx
- python313Packages.onnx.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist

---
### `x86_64-darwin`

  :fast_forward: 10 packages marked as broken and skipped:

- khoj
- khoj.dist
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :x: 20 packages failed to build:

- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.onnxslim
- python312Packages.onnxslim.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist

  :white_check_mark: 33 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- deface
- deface.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.sparsezoo
- python312Packages.sparsezoo.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.onnx
- python313Packages.onnx.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- unstructured-api
- vectorcode
- vectorcode.dist

---
### `aarch64-darwin`

  :fast_forward: 22 packages marked as broken and skipped:

- khoj
- khoj.dist
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 20 packages failed to build:

- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.onnxslim
- python312Packages.onnxslim.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist

  :white_check_mark: 73 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- deface
- deface.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.sparsezoo
- python312Packages.sparsezoo.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.onnx
- python313Packages.onnx.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- unstructured-api
- vectorcode
- vectorcode.dist
