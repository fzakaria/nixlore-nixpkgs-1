From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Thu, 17 Jul 2025 07:54:09 +0000
Message-ID: <424177.c3083013024@nixpkgs.nixlore.dev>
In-Reply-To: <424177@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#issuecomment-3083013024
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strange, just rebased and this is what I get

```
Check whether the following modules can be imported: mlx_lm
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --deselect=tests/test_datsets.py::TestDatasets::test_hf --deselect=tes
ts/test_models.py::TestModels::test_bitnet
============================= test session starts ==============================
platform darwin -- Python 3.12.11, pytest-8.3.5, pluggy-1.6.0
rootdir: /private/tmp/nix-build-python3.12-mlx-lm-0.26.0.drv-0/source
collected 115 items / 2 deselected / 113 selected                              

tests/test_datsets.py ...                                                [  2%]
tests/test_finetune.py ...............                                   [ 15%]
tests/test_generate.py ......                                            [ 21%]
tests/test_gguf.py .                                                     [ 22%]
tests/test_models.py ........................s.....................      [ 62%]
tests/test_prompt_cache.py .........                                     [ 70%]
tests/test_sample_utils.py ....                                          [ 74%]
tests/test_server.py .................                                   [ 89%]
tests/test_tokenizers.py ....                                            [ 92%]
tests/test_tuner_utils.py ..                                             [ 94%]
tests/test_utils.py ....                                                 [ 98%]
tests/test_utils_load_model.py ..                                        [100%]

=========== 112 passed, 1 skipped, 2 deselected in 80.89s (0:01:20) ============
Finished executing pytestCheckPhase
pytestCheckPhase completed in 1 minutes 21 seconds
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
copying 2 paths...
copying path '/nix/store/7v38mjh0gi0l958vlxblpj66v6j28m1y-python3.12-mlx-lm-0.26.0' from 'ssh:
//mac.prob'...
copying path '/nix/store/gfc91p6cd67icc33lvnpxzs2kycc5vdr-python3.12-mlx-lm-0.26.0-dist' from 
'ssh://mac.prob'...
/nix/store/7v38mjh0gi0l958vlxblpj66v6j28m1y-python3.12-mlx-lm-0.26.0
```
