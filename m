From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: disable tests that fail on Darwin
Date: Sun, 06 Jul 2025 15:01:52 +0000
Message-ID: <422747.c3041907663@nixpkgs.nixlore.dev>
In-Reply-To: <422747@nixpkgs.nixlore.dev>
References: <422747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422747#issuecomment-3041907663
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422747`
Commit: `9aefb6795023ebcf6f863f28da3d15862ca983a9`

---
### `aarch64-darwin`

  :x: 27 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 54 packages built:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.docling
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.peacasso
- python312Packages.peacasso.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.trl
- python312Packages.trl.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist

---

Error logs: `aarch64-darwin`

python312Packages.sentence-transformers
<pre>configfile: pyproject.toml
testpaths: tests
plugins: cov-nixpkgs-stub-1.0.0, hypothesis-6.131.17
collecting ...
collected 508 items / 449 deselected / 1 skipped / 59 selected

tests/cross_encoder/test_deprecated_imports.py ......                    [ 10%]
tests/evaluation/test_binary_classification_evaluator.py ..              [ 13%]
tests/models/test_router.py ...........                                  [ 32%]
tests/models/test_static_embedding.py ss                                 [ 35%]
tests/samplers/test_group_by_label_batch_sampler.py ...                  [ 40%]
tests/samplers/test_no_duplicates_batch_sampler.py ...                   [ 45%]
tests/samplers/test_round_robin_batch_sampler.py ..                      [ 49%]
tests/test_cmnrl.py ..                                                   [ 52%]
tests/test_sparse_tensor.py ..Fatal Python error: Segmentation fault

Thread 0x0000000367b1f000 (most recent call first):
Fatal Python error: Segmentation fault

  File /nix/store/0znljckc2qhpsjs033wjc07xzqiysp3g-pytest-check-hook/nix-support/setup-hook: line 23:  3935 Segmentation fault: 11  /nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.sentence-transformers
<pre>
tests/cross_encoder/test_deprecated_imports.py ......                    [ 10%]
tests/evaluation/test_binary_classification_evaluator.py ..              [ 13%]
tests/models/test_router.py ...........                                  [ 32%]
tests/models/test_static_embedding.py ss                                 [ 35%]
tests/samplers/test_group_by_label_batch_sampler.py ...                  [ 40%]
tests/samplers/test_no_duplicates_batch_sampler.py ...                   [ 45%]
tests/samplers/test_round_robin_batch_sampler.py ..                      [ 49%]
tests/test_cmnrl.py ..                                                   [ 52%]
tests/test_sparse_tensor.py ..Fatal Python error: Segmentation fault

Thread 0x0000000368d1f000 (most recent call first):
  File "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/threading.py", line 363 in wait
  File "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/threading.py", line 659 in wait
  File "/nix/store/l8xv8gwwsp628xdqxy3h4fyjhxsfr0bm-python3.13-tqdm-4.67.1/lib/python3.13/site-packages/tqdm/_monitor.py", line 60 in run
  File "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/threading.py", line 1043 in _bootstrap_inner
  File "/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/threading.py", line 1014 in _bootstrap

Thread 0x00000002036bdf00 (most recent call first):
  File /nix/store/w2k4627hj4xfsz1kwh3bxblv425yw726-pytest-check-hook/nix-support/setup-hook: line 23: 11004 Segmentation fault: 11  /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3.13 "${flagsArray[@]}"</pre>
