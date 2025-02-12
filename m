From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpyro: 0.16.1 -> 0.17.0
Date: Wed, 12 Feb 2025 03:36:55 +0000
Message-ID: <379958.c2652582614@nixpkgs.nixlore.dev>
In-Reply-To: <379958@nixpkgs.nixlore.dev>
References: <379958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379958#issuecomment-2652582614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get
```
=================================== FAILURES ===================================
__________________________ test/test_distributions.py __________________________
[gw0] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw0' crashed while running 'test/test_distributions.py::test_log_prob[False-prepend_shape2-ZeroSumNormal-None-params141]'
__________________________ test/test_distributions.py __________________________
[gw7] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw7' crashed while running 'test/test_distributions.py::test_entropy_samples[Wishart-_wishart_to_scipy-params131]'
__________________________ test/test_distributions.py __________________________
[gw5] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw5' crashed while running 'test/test_distributions.py::test_cdf_and_icdf[LowerTruncatedPowerLaw-None-params148]'
__________________________ test/test_distributions.py __________________________
[gw4] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw4' crashed while running 'test/test_distributions.py::test_log_prob[True-prepend_shape2-LogUniform-<lambda>-params71]'
__________________________ test/test_distributions.py __________________________
[gw8] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw8' crashed while running 'test/test_distributions.py::test_mean_var[SineBivariateVonMises-None-params213]'
__________________________ test/test_distributions.py __________________________
[gw6] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw6' crashed while running 'test/test_distributions.py::test_distribution_constraints[prepend_shape2-EulerMaruyama-None-params20]'
_________________________ test/infer/test_autoguide.py _________________________
[gw1] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw1' crashed while running 'test/infer/test_autoguide.py::test_auto_batched[AutoBatchedMultivariateNormal]'
___________________________ test/infer/test_mcmc.py ____________________________
[gw3] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw3' crashed while running 'test/infer/test_mcmc.py::test_logistic_regression_x64[SA]'
_________________________ test/contrib/test_funsor.py __________________________
[gw2] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw2' crashed while running 'test/contrib/test_funsor.py::test_scan_history[10-2]'
_______________________________ test/test_gof.py _______________________________
[gw11] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw11' crashed while running 'test/test_gof.py::test_gof[_TruncatedNormal-_truncnorm_to_scipy-params121]'
__________________________ test/test_distributions.py __________________________
[gw10] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw10' crashed while running 'test/test_distributions.py::test_log_prob_LKJCholesky_uniform[5]'
__________________________ test/test_distributions.py __________________________
[gw9] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw9' crashed while running 'test/test_distributions.py::test_log_prob[True-prepend_shape2-MultivariateNormal-_mvn_to_scipy-params81]'
_______________________________ test/test_gof.py _______________________________
[gw12] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw12' crashed while running 'test/test_gof.py::test_gof[SineSkewedVonMisesBatched-None-params169]'
___________________________ test/infer/test_mcmc.py ____________________________
[gw19] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw19' crashed while running 'test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]'
_________________________ test/infer/test_autoguide.py _________________________
[gw14] linux -- Python 3.12.8 /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12
worker 'gw14' crashed while running 'test/infer/test_autoguide.py::test_beta_bernoulli[AutoBNAFNormal]'
```
which might be related to the recent merge of staging-next.
