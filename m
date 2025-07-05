From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] [python312Packages.]onnxruntime: 1.21.0 -> 1.22.0
Date: Sat, 05 Jul 2025 10:24:39 +0000
Message-ID: <421711.c3038708468@nixpkgs.nixlore.dev>
In-Reply-To: <421711@nixpkgs.nixlore.dev>
References: <421711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421711#issuecomment-3038708468
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421711`
Commit: `444508f2f482b4ddf952ef849006945ebd392f75`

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

  :x: 10 packages failed to build:

- exo
- exo.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.whisperx
- python313Packages.whisperx.dist

  :white_check_mark: 218 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aitrack
- calibre
- deface
- deface.dist
- docling (python312Packages.docling)
- docling-serve (python312Packages.docling-serve)
- docling-serve.dist (python312Packages.docling-serve.dist)
- docling.dist (python312Packages.docling.dist)
- envision
- frigate
- ieda
- immich-machine-learning
- immich-machine-learning.dist
- lacus
- lacus.dist
- livecaptions
- local-ai
- maa-assistant-arknights
- maa-cli
- magika (python312Packages.magika)
- magika.dist (python312Packages.magika.dist)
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
- owocr
- owocr.dist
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
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- whisperx (python312Packages.whisperx)
- whisperx.dist (python312Packages.whisperx.dist)
- python313Packages.docling
- python313Packages.docling-serve
- python313Packages.docling-serve.dist
- python313Packages.docling.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.magika
- python313Packages.magika.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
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
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- rembg
- rembg.dist
- seagoat
- seagoat.dist
- unbook
- unstructured-api
- vectorcode
- vectorcode.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wivrn
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

python312Packages.tinygrad
<pre>test/test_transcendental.py::TestFromFuzzer::test_log2
  /build/source/test/test_transcendental.py:101: RuntimeWarning: overflow encountered in cast
    _test_value(-fmin * scale)

test/test_transcendental.py::TestFromFuzzer::test_log2
  /build/source/test/test_transcendental.py:97: RuntimeWarning: divide by zero encountered in log2
    np.testing.assert_allclose(Tensor([n], dtype=dtype).log2().numpy(), np.log2(np.array([n], dtype=_to_np_dtype(dtype))), atol=ulp, rtol=1e-5)

test/unit/test_disk_cache.py::DiskCache::test_putotherprocess
  /nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=460) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/unit/test_disk_cache.py::DiskCache::test_getotherprocess
  /nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=496) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_schedule.py::TestSchedule::test_conv2d_half - RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
= 1 failed, 2317 passed, 356 skipped, 51 xfailed, 19 warnings in 202.44s (0:03:22) =</pre>
