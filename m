From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneDNN: 3.8 -> 3.8.1
Date: Sun, 15 Jun 2025 09:18:42 +0000
Message-ID: <412753.c2973611463@nixpkgs.nixlore.dev>
In-Reply-To: <412753@nixpkgs.nixlore.dev>
References: <412753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412753#issuecomment-2973611463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412753`
Commit: `c999414503cefabe2c9aac1ffb0db5de2b838bc9`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- vectorcode
- vectorcode.dist

  :white_check_mark: 217 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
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
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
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
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.kserve
- python312Packages.kserve.dist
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
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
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
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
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
- python313Packages.kserve
- python313Packages.kserve.dist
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
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.whisperx
- python313Packages.whisperx.dist
- rembg
- rembg.dist
- seagoat
- seagoat.dist
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

python312Packages.distrax
<pre>    x = jnp.zeros([], dtype)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_cdf
  /build/source/distrax/_src/distributions/von_mises_test.py:318: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(cdf), logcdf, atol=1e-4, rtol=1e-4)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_survival
  /build/source/distrax/_src/distributions/von_mises_test.py:327: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(surv), logsurv, atol=1e-4, rtol=1e-4)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED distrax/_src/distributions/quantized_test.py::QuantizedTFPUniform::test_log_prob_low cutoffs, 1-d array__with_device
FAILED distrax/_src/distributions/normal_test.py::NormalTest::test_slice_range
FAILED distrax/_src/distributions/beta_test.py::BetaTest::test_sample_values_sample__with_device
FAILED distrax/_src/distributions/uniform_float64_test.py::UniformFloat64Test::test_dtype_float32__with_jit
FAILED distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_method_with_input_2d dist, 2d value__without_jit
FAILED distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_cdf
FAILED distrax/_src/utils/monte_carlo_test.py::McTest::test_estimate_kl_with_dice
=== 7 failed, 5708 passed, 1025 skipped, 2204 warnings in 1466.30s (0:24:26) ===</pre>

python312Packages.mmcv
<pre>  File "/nix/store/pi5r98rj1yrd2rwarmxci6hd1h9b9shn-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 1010, in build_extensions
    build_ext.build_extensions(self)
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 484, in build_extensions
    self._build_extensions_serial()
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 510, in _build_extensions_serial
    self.build_extension(ext)
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/command/build_ext.py", line 264, in build_extension
    _build_ext.build_extension(self, ext)
  File "/nix/store/mzkzsbrp7vy4sx09ggqsa8i5v4gp50nc-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 565, in build_extension
    objects = self.compiler.compile(
              ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pi5r98rj1yrd2rwarmxci6hd1h9b9shn-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 815, in unix_wrap_ninja_compile
    _write_ninja_file_and_compile_objects(
  File "/nix/store/pi5r98rj1yrd2rwarmxci6hd1h9b9shn-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2159, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
  File "/nix/store/pi5r98rj1yrd2rwarmxci6hd1h9b9shn-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2522, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python312Packages.numpyro
<pre>FAILED test/contrib/stochastic_support/test_sdvi.py::test_autoguides[AutoNormal]
FAILED test/infer/test_hmc_gibbs.py::test_estimate_likelihood[NUTS]
FAILED test/test_distributions.py::test_distribution_constraints[prepend_shape0-GaussianCopulaBeta-None-params36]
FAILED test/test_distributions.py::test_log_prob[False-prepend_shape1-EulerMaruyama-None-params26]
FAILED test/test_distributions.py::test_vmap_dist[Chi2-<lambda>-params12]
FAILED test/test_distributions.py::test_log_prob[True-prepend_shape2-Wishart-_wishart_to_scipy-params134]
FAILED test/test_distributions.py::test_expand[sample_shape0-prepend_shape1-LKJ-None-params60]
FAILED test/test_distributions.py::test_expand[sample_shape1-prepend_shape1-Normal-<lambda>-params100]
FAILED test/test_distributions.py::test_log_prob_gradient[_Gaussian2DMixture-None-params149]
FAILED test/test_distributions.py::test_vmap_dist[OrderedLogistic-None-params199]
FAILED test/infer/test_reparam.py::test_circular[(3, 2)]
FAILED test/test_distributions.py::test_jit_log_likelihood[Beta-<lambda>-params7]
FAILED test/test_distributions.py::test_log_prob[False-prepend_shape1-GeometricProbs-<lambda>-params182]
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]
FAILED test/test_distributions.py::test_vmap_dist[CAR-None-params86]
FAILED test/infer/test_hmc_util.py::test_welford_covariance[True-False-True]
FAILED test/infer/test_mcmc.py::test_compile_warmup_run[True-sequential-2]
FAILED test/test_distributions.py::test_dist_shape[prepend_shape2-GaussianCopulaBeta-None-params36]
FAILED test/test_distributions.py::test_mean_var[GaussianCopulaBeta-None-params38]
= 25 failed, 7736 passed, 1655 skipped, 49 xfailed, 1 xpassed, 331 warnings in 5789.60s (1:36:29) =</pre>

vectorcode
<pre> - Adding src/vectorcode/subcommands/hooks.py -> vectorcode/subcommands/hooks.py
 - Adding src/vectorcode/subcommands/init.py -> vectorcode/subcommands/init.py
 - Adding src/vectorcode/subcommands/ls.py -> vectorcode/subcommands/ls.py
 - Adding src/vectorcode/subcommands/prompt.py -> vectorcode/subcommands/prompt.py
 - Adding src/vectorcode/subcommands/query/__init__.py -> vectorcode/subcommands/query/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/__init__.py -> vectorcode/subcommands/query/reranker/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/base.py -> vectorcode/subcommands/query/reranker/base.py
 - Adding src/vectorcode/subcommands/query/reranker/cross_encoder.py -> vectorcode/subcommands/query/reranker/cross_encoder.py
 - Adding src/vectorcode/subcommands/query/reranker/naive.py -> vectorcode/subcommands/query/reranker/naive.py
 - Adding src/vectorcode/subcommands/update.py -> vectorcode/subcommands/update.py
 - Adding src/vectorcode/subcommands/vectorise.py -> vectorcode/subcommands/vectorise.py
 - Adding vectorcode-0.6.10.dist-info/RECORD -> vectorcode-0.6.10.dist-info/RECORD
Successfully built vectorcode-0.6.10-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for vectorcode-0.6.10-py3-none-any.whl
  - chromadb<=0.6.3 not satisfied by version 1.0.12</pre>
