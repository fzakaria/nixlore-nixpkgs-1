From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.numpyro: 0.15.2 -> 0.15.3
Date: Sun, 22 Sep 2024 16:36:33 +0000
Message-ID: <342734.c2366864383@nixpkgs.nixlore.dev>
In-Reply-To: <342734@nixpkgs.nixlore.dev>
References: <342734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342734#issuecomment-2366864383
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342734` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist

  16 packages failed to build:

- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.corner
- python311Packages.corner.dist
- python311Packages.flowmc
- python311Packages.flowmc.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist

from `logs/python312Packages.numpyro.log`:
```
=================================== FAILURES ===================================
________________________ test/contrib/test_enum_elbo.py ________________________
[gw7] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw7' crashed while running 'test/contrib/test_enum_elbo.py::test_guide_plate_contraction'
_________________________ test/infer/test_autoguide.py _________________________
[gw10] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw10' crashed while running 'test/infer/test_autoguide.py::test_logistic_regression[Trace_ELBO-AutoDiagonalNormal]'
___________________________ test/infer/test_mcmc.py ____________________________
[gw11] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw11' crashed while running 'test/infer/test_mcmc.py::test_chain_jit_args_smoke[False-sequential]'
________________________ test/infer/test_infer_util.py _________________________
[gw2] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw2' crashed while running 'test/infer/test_infer_util.py::test_initialize_model_dirichlet_categorical[init_strategy1]'
_________________________ test/pyroapi/test_pyroapi.py _________________________
[gw1] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw1' crashed while running 'test/pyroapi/test_pyroapi.py::test_optimizer[Adam-optim_kwargs0-jit]'
____________________________ test/infer/test_svi.py ____________________________
[gw4] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw4' crashed while running 'test/infer/test_svi.py::test_renyi_create_plates[3-5]'
___________________________ test/infer/test_mcmc.py ____________________________
[gw9] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw9' crashed while running 'test/infer/test_mcmc.py::test_chain[parallel-False]'
__________________________ test/ops/test_indexing.py ___________________________
[gw8] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw8' crashed while running 'test/ops/test_indexing.py::test_value[()-()-(4, 3, 2)-()]'
_________________________ test/infer/test_autoguide.py _________________________
[gw0] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw0' crashed while running 'test/infer/test_autoguide.py::test_autosldais'
_________________________ test/infer/test_hmc_util.py __________________________
[gw3] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw3' crashed while running 'test/infer/test_hmc_util.py::test_warmup_adapter[False]'
___________________________ test/infer/test_mcmc.py ____________________________
[gw5] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw5' crashed while running 'test/infer/test_mcmc.py::test_logistic_regression_x64[SA]'
___________________________ test/infer/test_mcmc.py ____________________________
[gw13] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw13' crashed while running 'test/infer/test_mcmc.py::test_chain[sequential-True]'
___________________________ test/infer/test_mcmc.py ____________________________
[gw6] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw6' crashed while running 'test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]'
___________________________ test/infer/test_mcmc.py ____________________________
[gw22] linux -- Python 3.12.5 /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
worker 'gw22' crashed while running 'test/infer/test_mcmc.py::test_uniform_normal[True]'

...

FAILED test/contrib/test_enum_elbo.py::test_guide_plate_contraction
FAILED test/infer/test_autoguide.py::test_logistic_regression[Trace_ELBO-AutoDiagonalNormal]
FAILED test/infer/test_mcmc.py::test_chain_jit_args_smoke[False-sequential]
FAILED test/infer/test_infer_util.py::test_initialize_model_dirichlet_categorical[init_strategy1]
FAILED test/pyroapi/test_pyroapi.py::test_optimizer[Adam-optim_kwargs0-jit]
FAILED test/infer/test_svi.py::test_renyi_create_plates[3-5]
FAILED test/infer/test_mcmc.py::test_chain[parallel-False]
FAILED test/ops/test_indexing.py::test_value[()-()-(4, 3, 2)-()]
FAILED test/infer/test_autoguide.py::test_autosldais
FAILED test/infer/test_hmc_util.py::test_warmup_adapter[False]
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[SA]
FAILED test/infer/test_mcmc.py::test_chain[sequential-True]
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]
FAILED test/infer/test_mcmc.py::test_uniform_normal[True]
```
