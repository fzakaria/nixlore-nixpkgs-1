From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphviz: 0.20.3 -> 0.21
Date: Sun, 15 Jun 2025 23:30:07 +0000
Message-ID: <417019.c2974755873@nixpkgs.nixlore.dev>
In-Reply-To: <417019@nixpkgs.nixlore.dev>
References: <417019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417019#issuecomment-2974755873
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417019`
Commit: `11919c49d3fbd072b2dcc0f6bbf862480ac45b83`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- mkchromecast
- mkchromecast.dist

  :x: 14 packages failed to build:

- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist

  :white_check_mark: 145 packages built:

- apkleaks
- apkleaks.dist
- arelle (python312Packages.arelle)
- arelle.dist (python312Packages.arelle.dist)
- arelle.doc (python312Packages.arelle.doc)
- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- diagrams-as-code
- diagrams-as-code.dist
- home-assistant-component-tests.roomba
- home-assistant-component-tests.snooz
- home-assistant-component-tests.sonos
- home-assistant-component-tests.volvooncall
- immich-machine-learning
- immich-machine-learning.dist
- jadx
- napalm
- napalm.dist
- nbutools
- nbutools.dist
- peering-manager
- prefect
- prefect.dist
- python312Packages.amqtt
- python312Packages.amqtt.dist
- python312Packages.arelle-headless
- python312Packages.arelle-headless.dist
- python312Packages.arelle-headless.doc
- python312Packages.consonance
- python312Packages.consonance.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.dissononce
- python312Packages.dissononce.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.graphviz
- python312Packages.graphviz.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.mxnet
- python312Packages.mxnet.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- python312Packages.pipdeptree
- python312Packages.pipdeptree.dist
- python312Packages.pyhepmc
- python312Packages.pyhepmc.dist
- python312Packages.pysnooz
- python312Packages.pysnooz.dist
- python312Packages.pytm
- python312Packages.pytm.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex-hosting-cli
- python312Packages.reflex-hosting-cli.dist
- python312Packages.reflex.dist
- python312Packages.roombapy
- python312Packages.roombapy.dist
- python312Packages.skidl
- python312Packages.skidl.dist
- python312Packages.soco
- python312Packages.soco.dist
- python312Packages.transitions
- python312Packages.transitions.dist
- python312Packages.volvooncall
- python312Packages.volvooncall.dist
- python312Packages.yowsup
- python312Packages.yowsup.dist
- python313Packages.amqtt
- python313Packages.amqtt.dist
- python313Packages.consonance
- python313Packages.consonance.dist
- python313Packages.diagrams
- python313Packages.diagrams.dist
- python313Packages.dissononce
- python313Packages.dissononce.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.graphviz
- python313Packages.graphviz.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.mxnet
- python313Packages.mxnet.dist
- python313Packages.osc-diagram
- python313Packages.osc-diagram.dist
- python313Packages.pipdeptree
- python313Packages.pipdeptree.dist
- python313Packages.pyhepmc
- python313Packages.pyhepmc.dist
- python313Packages.pysnooz
- python313Packages.pysnooz.dist
- python313Packages.pytm
- python313Packages.pytm.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex-hosting-cli
- python313Packages.reflex-hosting-cli.dist
- python313Packages.reflex.dist
- python313Packages.roombapy
- python313Packages.roombapy.dist
- python313Packages.soco
- python313Packages.soco.dist
- python313Packages.transitions
- python313Packages.transitions.dist
- python313Packages.volvooncall
- python313Packages.volvooncall.dist
- python313Packages.yowsup
- python313Packages.yowsup.dist
- quark-engine
- quark-engine.dist
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- sbomnix
- sbomnix.dist
- soco-cli
- soco-cli.dist
- strictdoc
- strictdoc.dist
- supergee
- wireviz
- wireviz.dist

---

Error logs: `x86_64-linux`

python312Packages.numpyro
<pre>FAILED test/test_distributions.py::test_log_prob[True-prepend_shape0-CirculantNormal-_circulant_to_scipy-params17]
FAILED test/test_distributions.py::test_log_prob[True-prepend_shape1-MultivariateStudentT-_multivariate_t_to_scipy-params97]
FAILED test/test_distributions.py::test_log_prob[True-prepend_shape1-Cauchy-<lambda>-params15]
FAILED test/infer/test_autoguide.py::test_autoguidelist_sample_posterior_with_sample_shape[sample_shape0-shape2-AutoBNAFNormal]
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[SA]
FAILED test/contrib/test_funsor.py::test_bernoulli_latent_model
FAILED test/test_distributions.py::test_mean_var[VonMises-<lambda>-params212]
FAILED test/test_distributions.py::test_log_prob_gradient[Wishart-_wishart_to_scipy-params135]
FAILED test/test_distributions.py::test_dist_pytree[GaussianCopulaBeta-None-params36]
FAILED test/test_gof.py::test_gof[CAR-None-params86]
FAILED test/test_distributions.py::test_sine_bivariate_von_mises_norm[1.0]
FAILED test/test_distributions.py::test_jit_log_likelihood[MultinomialLogits-<lambda>-params186]
FAILED test/test_distributions.py::test_distribution_constraints[prepend_shape2-CirculantNormal-_circulant_to_scipy-params17]
FAILED test/infer/test_autoguide.py::test_autoguidelist_sample_posterior_with_sample_shape[sample_shape2-shape1-AutoDiagonalNormal]
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]
FAILED test/infer/test_autoguide.py::test_beta_bernoulli[AutoBNAFNormal]
FAILED test/test_gof.py::test_gof[MultivariateStudentT-_multivariate_t_to_scipy-params93]
FAILED test/contrib/test_funsor.py::test_scan_history[3-2]
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[ESS]
= 21 failed, 7740 passed, 1655 skipped, 49 xfailed, 1 xpassed, 330 warnings in 2758.25s (0:45:58) =</pre>
