From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ax: 0.3.7 -> 0.4.0
Date: Fri, 10 May 2024 08:28:22 +0000
Message-ID: <310513.r2049585582@nixpkgs.nixlore.dev>
In-Reply-To: <310513@nixpkgs.nixlore.dev>
References: <310513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310513#pullrequestreview-2049585582
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.12 is failing

log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/f3snyylqnpjhlx7kj2zam1r6pwb1cypr-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/website/versioned_sidebars/.gitkeep
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.4.0
Including all tracked files automatically
Creating a wheel...
* Getting build dependencies for wheel...
* Building wheel...
WARNING setuptools_scm.pyproject_reading toml section missing 'pyproject.toml does not contain a tool.setuptools_scm section'
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/ax
copying ax/__init__.py -> build/lib/ax
copying ax/version.py -> build/lib/ax
creating build/lib/ax/benchmark
copying ax/benchmark/__init__.py -> build/lib/ax/benchmark
copying ax/benchmark/benchmark.py -> build/lib/ax/benchmark
copying ax/benchmark/benchmark_method.py -> build/lib/ax/benchmark
copying ax/benchmark/benchmark_problem.py -> build/lib/ax/benchmark
copying ax/benchmark/benchmark_result.py -> build/lib/ax/benchmark
creating build/lib/ax/core
copying ax/core/__init__.py -> build/lib/ax/core
copying ax/core/arm.py -> build/lib/ax/core
copying ax/core/base_trial.py -> build/lib/ax/core
copying ax/core/batch_trial.py -> build/lib/ax/core
copying ax/core/data.py -> build/lib/ax/core
copying ax/core/experiment.py -> build/lib/ax/core
copying ax/core/formatting_utils.py -> build/lib/ax/core
copying ax/core/generation_strategy_interface.py -> build/lib/ax/core
copying ax/core/generator_run.py -> build/lib/ax/core
copying ax/core/map_data.py -> build/lib/ax/core
copying ax/core/map_metric.py -> build/lib/ax/core
copying ax/core/metric.py -> build/lib/ax/core
copying ax/core/multi_type_experiment.py -> build/lib/ax/core
copying ax/core/objective.py -> build/lib/ax/core
copying ax/core/observation.py -> build/lib/ax/core
copying ax/core/optimization_config.py -> build/lib/ax/core
copying ax/core/outcome_constraint.py -> build/lib/ax/core
copying ax/core/parameter.py -> build/lib/ax/core
copying ax/core/parameter_constraint.py -> build/lib/ax/core
copying ax/core/parameter_distribution.py -> build/lib/ax/core
copying ax/core/risk_measures.py -> build/lib/ax/core
copying ax/core/runner.py -> build/lib/ax/core
copying ax/core/search_space.py -> build/lib/ax/core
copying ax/core/trial.py -> build/lib/ax/core
copying ax/core/types.py -> build/lib/ax/core
copying ax/core/utils.py -> build/lib/ax/core
creating build/lib/ax/early_stopping
copying ax/early_stopping/__init__.py -> build/lib/ax/early_stopping
copying ax/early_stopping/utils.py -> build/lib/ax/early_stopping
creating build/lib/ax/exceptions
copying ax/exceptions/__init__.py -> build/lib/ax/exceptions
copying ax/exceptions/constants.py -> build/lib/ax/exceptions
copying ax/exceptions/core.py -> build/lib/ax/exceptions
copying ax/exceptions/data_provider.py -> build/lib/ax/exceptions
copying ax/exceptions/generation_strategy.py -> build/lib/ax/exceptions
copying ax/exceptions/model.py -> build/lib/ax/exceptions
copying ax/exceptions/storage.py -> build/lib/ax/exceptions
creating build/lib/ax/global_stopping
copying ax/global_stopping/__init__.py -> build/lib/ax/global_stopping
creating build/lib/ax/metrics
copying ax/metrics/__init__.py -> build/lib/ax/metrics
copying ax/metrics/botorch_test_problem.py -> build/lib/ax/metrics
copying ax/metrics/branin.py -> build/lib/ax/metrics
copying ax/metrics/branin_map.py -> build/lib/ax/metrics
copying ax/metrics/chemistry.py -> build/lib/ax/metrics
copying ax/metrics/curve.py -> build/lib/ax/metrics
copying ax/metrics/dict_lookup.py -> build/lib/ax/metrics
copying ax/metrics/factorial.py -> build/lib/ax/metrics
copying ax/metrics/hartmann6.py -> build/lib/ax/metrics
copying ax/metrics/l2norm.py -> build/lib/ax/metrics
copying ax/metrics/noisy_function.py -> build/lib/ax/metrics
copying ax/metrics/noisy_function_map.py -> build/lib/ax/metrics
copying ax/metrics/sklearn.py -> build/lib/ax/metrics
copying ax/metrics/tensorboard.py -> build/lib/ax/metrics
copying ax/metrics/torchx.py -> build/lib/ax/metrics
creating build/lib/ax/modelbridge
copying ax/modelbridge/__init__.py -> build/lib/ax/modelbridge
copying ax/modelbridge/base.py -> build/lib/ax/modelbridge
copying ax/modelbridge/cross_validation.py -> build/lib/ax/modelbridge
copying ax/modelbridge/discrete.py -> build/lib/ax/modelbridge
copying ax/modelbridge/dispatch_utils.py -> build/lib/ax/modelbridge
copying ax/modelbridge/external_generation_node.py -> build/lib/ax/modelbridge
copying ax/modelbridge/factory.py -> build/lib/ax/modelbridge
copying ax/modelbridge/generation_node.py -> build/lib/ax/modelbridge
copying ax/modelbridge/generation_strategy.py -> build/lib/ax/modelbridge
copying ax/modelbridge/map_torch.py -> build/lib/ax/modelbridge
copying ax/modelbridge/model_spec.py -> build/lib/ax/modelbridge
copying ax/modelbridge/modelbridge_utils.py -> build/lib/ax/modelbridge
copying ax/modelbridge/pairwise.py -> build/lib/ax/modelbridge
copying ax/modelbridge/prediction_utils.py -> build/lib/ax/modelbridge
copying ax/modelbridge/random.py -> build/lib/ax/modelbridge
copying ax/modelbridge/registry.py -> build/lib/ax/modelbridge
copying ax/modelbridge/torch.py -> build/lib/ax/modelbridge
copying ax/modelbridge/transition_criterion.py -> build/lib/ax/modelbridge
creating build/lib/ax/models
copying ax/models/__init__.py -> build/lib/ax/models
copying ax/models/base.py -> build/lib/ax/models
copying ax/models/discrete_base.py -> build/lib/ax/models
copying ax/models/model_utils.py -> build/lib/ax/models
copying ax/models/torch_base.py -> build/lib/ax/models
copying ax/models/types.py -> build/lib/ax/models
copying ax/models/winsorization_config.py -> build/lib/ax/models
creating build/lib/ax/plot
copying ax/plot/__init__.py -> build/lib/ax/plot
copying ax/plot/bandit_rollout.py -> build/lib/ax/plot
copying ax/plot/base.py -> build/lib/ax/plot
copying ax/plot/color.py -> build/lib/ax/plot
copying ax/plot/contour.py -> build/lib/ax/plot
copying ax/plot/diagnostic.py -> build/lib/ax/plot
copying ax/plot/feature_importances.py -> build/lib/ax/plot
copying ax/plot/helper.py -> build/lib/ax/plot
copying ax/plot/marginal_effects.py -> build/lib/ax/plot
copying ax/plot/parallel_coordinates.py -> build/lib/ax/plot
copying ax/plot/pareto_frontier.py -> build/lib/ax/plot
copying ax/plot/pareto_utils.py -> build/lib/ax/plot
copying ax/plot/render.py -> build/lib/ax/plot
copying ax/plot/scatter.py -> build/lib/ax/plot
copying ax/plot/slice.py -> build/lib/ax/plot
copying ax/plot/table_view.py -> build/lib/ax/plot
copying ax/plot/trace.py -> build/lib/ax/plot
creating build/lib/ax/runners
copying ax/runners/__init__.py -> build/lib/ax/runners
copying ax/runners/simulated_backend.py -> build/lib/ax/runners
copying ax/runners/single_running_trial_mixin.py -> build/lib/ax/runners
copying ax/runners/synthetic.py -> build/lib/ax/runners
copying ax/runners/torchx.py -> build/lib/ax/runners
creating build/lib/ax/service
copying ax/service/__init__.py -> build/lib/ax/service
copying ax/service/ax_client.py -> build/lib/ax/service
copying ax/service/interactive_loop.py -> build/lib/ax/service
copying ax/service/managed_loop.py -> build/lib/ax/service
copying ax/service/scheduler.py -> build/lib/ax/service
creating build/lib/ax/storage
copying ax/storage/__init__.py -> build/lib/ax/storage
copying ax/storage/botorch_modular_registry.py -> build/lib/ax/storage
copying ax/storage/metric_registry.py -> build/lib/ax/storage
copying ax/storage/registry_bundle.py -> build/lib/ax/storage
copying ax/storage/runner_registry.py -> build/lib/ax/storage
copying ax/storage/transform_registry.py -> build/lib/ax/storage
copying ax/storage/utils.py -> build/lib/ax/storage
creating build/lib/ax/utils
copying ax/utils/__init__.py -> build/lib/ax/utils
creating build/lib/ax/benchmark/methods
copying ax/benchmark/methods/__init__.py -> build/lib/ax/benchmark/methods
copying ax/benchmark/methods/modular_botorch.py -> build/lib/ax/benchmark/methods
copying ax/benchmark/methods/sobol.py -> build/lib/ax/benchmark/methods
creating build/lib/ax/benchmark/metrics
copying ax/benchmark/metrics/__init__.py -> build/lib/ax/benchmark/metrics
copying ax/benchmark/metrics/base.py -> build/lib/ax/benchmark/metrics
copying ax/benchmark/metrics/benchmark.py -> build/lib/ax/benchmark/metrics
copying ax/benchmark/metrics/jenatton.py -> build/lib/ax/benchmark/metrics
copying ax/benchmark/metrics/utils.py -> build/lib/ax/benchmark/metrics
creating build/lib/ax/benchmark/problems
copying ax/benchmark/problems/__init__.py -> build/lib/ax/benchmark/problems
copying ax/benchmark/problems/hd_embedding.py -> build/lib/ax/benchmark/problems
copying ax/benchmark/problems/registry.py -> build/lib/ax/benchmark/problems
copying ax/benchmark/problems/surrogate.py -> build/lib/ax/benchmark/problems
creating build/lib/ax/benchmark/runners
copying ax/benchmark/runners/__init__.py -> build/lib/ax/benchmark/runners
copying ax/benchmark/runners/base.py -> build/lib/ax/benchmark/runners
copying ax/benchmark/runners/botorch_test.py -> build/lib/ax/benchmark/runners
copying ax/benchmark/runners/surrogate.py -> build/lib/ax/benchmark/runners
creating build/lib/ax/benchmark/tests
copying ax/benchmark/tests/__init__.py -> build/lib/ax/benchmark/tests
copying ax/benchmark/tests/test_benchmark.py -> build/lib/ax/benchmark/tests
copying ax/benchmark/tests/test_benchmark_method.py -> build/lib/ax/benchmark/tests
copying ax/benchmark/tests/test_benchmark_problem.py -> build/lib/ax/benchmark/tests
creating build/lib/ax/benchmark/problems/hpo
copying ax/benchmark/problems/hpo/__init__.py -> build/lib/ax/benchmark/problems/hpo
copying ax/benchmark/problems/hpo/pytorch_cnn.py -> build/lib/ax/benchmark/problems/hpo
copying ax/benchmark/problems/hpo/torchvision.py -> build/lib/ax/benchmark/problems/hpo
creating build/lib/ax/benchmark/problems/synthetic
copying ax/benchmark/problems/synthetic/__init__.py -> build/lib/ax/benchmark/problems/synthetic
creating build/lib/ax/benchmark/problems/synthetic/discretized
copying ax/benchmark/problems/synthetic/discretized/__init__.py -> build/lib/ax/benchmark/problems/synthetic/discretized
copying ax/benchmark/problems/synthetic/discretized/mixed_integer.py -> build/lib/ax/benchmark/problems/synthetic/discretized
creating build/lib/ax/benchmark/problems/synthetic/hss
copying ax/benchmark/problems/synthetic/hss/__init__.py -> build/lib/ax/benchmark/problems/synthetic/hss
copying ax/benchmark/problems/synthetic/hss/jenatton.py -> build/lib/ax/benchmark/problems/synthetic/hss
creating build/lib/ax/benchmark/tests/methods
copying ax/benchmark/tests/methods/__init__.py -> build/lib/ax/benchmark/tests/methods
copying ax/benchmark/tests/methods/test_methods.py -> build/lib/ax/benchmark/tests/methods
creating build/lib/ax/benchmark/tests/metrics
copying ax/benchmark/tests/metrics/__init__.py -> build/lib/ax/benchmark/tests/metrics
copying ax/benchmark/tests/metrics/test_benchmark_metric.py -> build/lib/ax/benchmark/tests/metrics
copying ax/benchmark/tests/metrics/test_jennaton.py -> build/lib/ax/benchmark/tests/metrics
creating build/lib/ax/benchmark/tests/problems
copying ax/benchmark/tests/problems/__init__.py -> build/lib/ax/benchmark/tests/problems
copying ax/benchmark/tests/problems/test_mixed_integer_problems.py -> build/lib/ax/benchmark/tests/problems
copying ax/benchmark/tests/problems/test_problem_storage.py -> build/lib/ax/benchmark/tests/problems
copying ax/benchmark/tests/problems/test_problems.py -> build/lib/ax/benchmark/tests/problems
copying ax/benchmark/tests/problems/test_surrogate_problems.py -> build/lib/ax/benchmark/tests/problems
creating build/lib/ax/benchmark/tests/runners
copying ax/benchmark/tests/runners/__init__.py -> build/lib/ax/benchmark/tests/runners
copying ax/benchmark/tests/runners/test_botorch_test_problem.py -> build/lib/ax/benchmark/tests/runners
copying ax/benchmark/tests/runners/test_surrogate_runner.py -> build/lib/ax/benchmark/tests/runners
creating build/lib/ax/core/tests
copying ax/core/tests/__init__.py -> build/lib/ax/core/tests
copying ax/core/tests/test_arm.py -> build/lib/ax/core/tests
copying ax/core/tests/test_batch_trial.py -> build/lib/ax/core/tests
copying ax/core/tests/test_data.py -> build/lib/ax/core/tests
copying ax/core/tests/test_experiment.py -> build/lib/ax/core/tests
copying ax/core/tests/test_formatting_utils.py -> build/lib/ax/core/tests
copying ax/core/tests/test_generation_strategy_interface.py -> build/lib/ax/core/tests
copying ax/core/tests/test_generator_run.py -> build/lib/ax/core/tests
copying ax/core/tests/test_map_data.py -> build/lib/ax/core/tests
copying ax/core/tests/test_map_metric.py -> build/lib/ax/core/tests
copying ax/core/tests/test_metric.py -> build/lib/ax/core/tests
copying ax/core/tests/test_multi_type_experiment.py -> build/lib/ax/core/tests
copying ax/core/tests/test_objective.py -> build/lib/ax/core/tests
copying ax/core/tests/test_observation.py -> build/lib/ax/core/tests
copying ax/core/tests/test_optimization_config.py -> build/lib/ax/core/tests
copying ax/core/tests/test_outcome_constraint.py -> build/lib/ax/core/tests
copying ax/core/tests/test_parameter.py -> build/lib/ax/core/tests
copying ax/core/tests/test_parameter_constraint.py -> build/lib/ax/core/tests
copying ax/core/tests/test_parameter_distribution.py -> build/lib/ax/core/tests
copying ax/core/tests/test_risk_measures.py -> build/lib/ax/core/tests
copying ax/core/tests/test_runner.py -> build/lib/ax/core/tests
copying ax/core/tests/test_search_space.py -> build/lib/ax/core/tests
copying ax/core/tests/test_trial.py -> build/lib/ax/core/tests
copying ax/core/tests/test_types.py -> build/lib/ax/core/tests
copying ax/core/tests/test_utils.py -> build/lib/ax/core/tests
creating build/lib/ax/early_stopping/strategies
copying ax/early_stopping/strategies/__init__.py -> build/lib/ax/early_stopping/strategies
copying ax/early_stopping/strategies/base.py -> build/lib/ax/early_stopping/strategies
copying ax/early_stopping/strategies/logical.py -> build/lib/ax/early_stopping/strategies
copying ax/early_stopping/strategies/percentile.py -> build/lib/ax/early_stopping/strategies
copying ax/early_stopping/strategies/threshold.py -> build/lib/ax/early_stopping/strategies
creating build/lib/ax/early_stopping/tests
copying ax/early_stopping/tests/__init__.py -> build/lib/ax/early_stopping/tests
copying ax/early_stopping/tests/test_strategies.py -> build/lib/ax/early_stopping/tests
creating build/lib/ax/global_stopping/strategies
copying ax/global_stopping/strategies/__init__.py -> build/lib/ax/global_stopping/strategies
copying ax/global_stopping/strategies/base.py -> build/lib/ax/global_stopping/strategies
copying ax/global_stopping/strategies/improvement.py -> build/lib/ax/global_stopping/strategies
creating build/lib/ax/global_stopping/tests
copying ax/global_stopping/tests/__init__.py -> build/lib/ax/global_stopping/tests
copying ax/global_stopping/tests/test_strategies.py -> build/lib/ax/global_stopping/tests
creating build/lib/ax/metrics/tests
copying ax/metrics/tests/__init__.py -> build/lib/ax/metrics/tests
copying ax/metrics/tests/test_chemistry.py -> build/lib/ax/metrics/tests
copying ax/metrics/tests/test_curve.py -> build/lib/ax/metrics/tests
copying ax/metrics/tests/test_dict_lookup.py -> build/lib/ax/metrics/tests
copying ax/metrics/tests/test_noisy_function.py -> build/lib/ax/metrics/tests
copying ax/metrics/tests/test_sklearn.py -> build/lib/ax/metrics/tests
copying ax/metrics/tests/test_tensorboard.py -> build/lib/ax/metrics/tests
creating build/lib/ax/modelbridge/strategies
copying ax/modelbridge/strategies/__init__.py -> build/lib/ax/modelbridge/strategies
copying ax/modelbridge/strategies/alebo.py -> build/lib/ax/modelbridge/strategies
copying ax/modelbridge/strategies/rembo.py -> build/lib/ax/modelbridge/strategies
creating build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/__init__.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_aepsych_criterion.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_alebo_strategy.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_base_modelbridge.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_cross_validation.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_discrete_modelbridge.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_dispatch_utils.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_external_generation_node.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_factory.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_generation_node.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_generation_strategy.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_hierarchical_search_space.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_map_torch_modelbridge.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_model_fit_metrics.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_model_spec.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_modelbridge_utils.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_pairwise_modelbridge.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_prediction_utils.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_random_modelbridge.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_registry.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_rembo_strategy.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_robust_modelbridge.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_torch_modelbridge.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_torch_moo_modelbridge.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_transform_utils.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_transition_criterion.py -> build/lib/ax/modelbridge/tests
copying ax/modelbridge/tests/test_utils.py -> build/lib/ax/modelbridge/tests
creating build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/__init__.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/base.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/cap_parameter.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/cast.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/centered_unit_x.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/choice_encode.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/convert_metric_names.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/deprecated_transform_mixin.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/derelativize.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/int_range_to_choice.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/int_to_float.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/inverse_gaussian_cdf_y.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/ivw.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/log.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/log_y.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/logit.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/map_unit_x.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/merge_repeated_measurements.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/metrics_as_task.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/one_hot.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/percentile_y.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/power_transform_y.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/relativize.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/remove_fixed.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/rounding.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/search_space_to_choice.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/search_space_to_float.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/standardize_y.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/stratified_standardize_y.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/task_encode.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/trial_as_task.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/unit_x.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/utils.py -> build/lib/ax/modelbridge/transforms
copying ax/modelbridge/transforms/winsorize.py -> build/lib/ax/modelbridge/transforms
creating build/lib/ax/models/discrete
copying ax/models/discrete/__init__.py -> build/lib/ax/models/discrete
copying ax/models/discrete/eb_thompson.py -> build/lib/ax/models/discrete
copying ax/models/discrete/full_factorial.py -> build/lib/ax/models/discrete
copying ax/models/discrete/thompson.py -> build/lib/ax/models/discrete
creating build/lib/ax/models/random
copying ax/models/random/__init__.py -> build/lib/ax/models/random
copying ax/models/random/alebo_initializer.py -> build/lib/ax/models/random
copying ax/models/random/base.py -> build/lib/ax/models/random
copying ax/models/random/rembo_initializer.py -> build/lib/ax/models/random
copying ax/models/random/sobol.py -> build/lib/ax/models/random
copying ax/models/random/uniform.py -> build/lib/ax/models/random
creating build/lib/ax/models/tests
copying ax/models/tests/__init__.py -> build/lib/ax/models/tests
copying ax/models/tests/test_alebo.py -> build/lib/ax/models/tests
copying ax/models/tests/test_alebo_initializer.py -> build/lib/ax/models/tests
copying ax/models/tests/test_base.py -> build/lib/ax/models/tests
copying ax/models/tests/test_botorch_defaults.py -> build/lib/ax/models/tests
copying ax/models/tests/test_botorch_kg.py -> build/lib/ax/models/tests
copying ax/models/tests/test_botorch_mes.py -> build/lib/ax/models/tests
copying ax/models/tests/test_botorch_model.py -> build/lib/ax/models/tests
copying ax/models/tests/test_botorch_moo_defaults.py -> build/lib/ax/models/tests
copying ax/models/tests/test_botorch_moo_model.py -> build/lib/ax/models/tests
copying ax/models/tests/test_cbo_lcea.py -> build/lib/ax/models/tests
copying ax/models/tests/test_cbo_lcem.py -> build/lib/ax/models/tests
copying ax/models/tests/test_cbo_sac.py -> build/lib/ax/models/tests
copying ax/models/tests/test_discrete.py -> build/lib/ax/models/tests
copying ax/models/tests/test_eb_thompson.py -> build/lib/ax/models/tests
copying ax/models/tests/test_full_factorial.py -> build/lib/ax/models/tests
copying ax/models/tests/test_fully_bayesian.py -> build/lib/ax/models/tests
copying ax/models/tests/test_model_utils.py -> build/lib/ax/models/tests
copying ax/models/tests/test_posterior_mean.py -> build/lib/ax/models/tests
copying ax/models/tests/test_random.py -> build/lib/ax/models/tests
copying ax/models/tests/test_randomforest.py -> build/lib/ax/models/tests
copying ax/models/tests/test_rembo.py -> build/lib/ax/models/tests
copying ax/models/tests/test_rembo_initializer.py -> build/lib/ax/models/tests
copying ax/models/tests/test_sobol.py -> build/lib/ax/models/tests
copying ax/models/tests/test_thompson.py -> build/lib/ax/models/tests
copying ax/models/tests/test_torch.py -> build/lib/ax/models/tests
copying ax/models/tests/test_torch_model_utils.py -> build/lib/ax/models/tests
copying ax/models/tests/test_torch_utils.py -> build/lib/ax/models/tests
copying ax/models/tests/test_uniform.py -> build/lib/ax/models/tests
creating build/lib/ax/models/torch
copying ax/models/torch/__init__.py -> build/lib/ax/models/torch
copying ax/models/torch/alebo.py -> build/lib/ax/models/torch
copying ax/models/torch/botorch.py -> build/lib/ax/models/torch
copying ax/models/torch/botorch_defaults.py -> build/lib/ax/models/torch
copying ax/models/torch/botorch_kg.py -> build/lib/ax/models/torch
copying ax/models/torch/botorch_mes.py -> build/lib/ax/models/torch
copying ax/models/torch/botorch_moo.py -> build/lib/ax/models/torch
copying ax/models/torch/botorch_moo_defaults.py -> build/lib/ax/models/torch
copying ax/models/torch/cbo_lcea.py -> build/lib/ax/models/torch
copying ax/models/torch/cbo_lcem.py -> build/lib/ax/models/torch
copying ax/models/torch/cbo_sac.py -> build/lib/ax/models/torch
copying ax/models/torch/frontier_utils.py -> build/lib/ax/models/torch
copying ax/models/torch/fully_bayesian.py -> build/lib/ax/models/torch
copying ax/models/torch/fully_bayesian_model_utils.py -> build/lib/ax/models/torch
copying ax/models/torch/posterior_mean.py -> build/lib/ax/models/torch
copying ax/models/torch/randomforest.py -> build/lib/ax/models/torch
copying ax/models/torch/rembo.py -> build/lib/ax/models/torch
copying ax/models/torch/utils.py -> build/lib/ax/models/torch
creating build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/__init__.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/acquisition.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/kernels.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/list_surrogate.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/model.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/multi_fidelity.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/optimizer_argparse.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/sebo.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/surrogate.py -> build/lib/ax/models/torch/botorch_modular
copying ax/models/torch/botorch_modular/utils.py -> build/lib/ax/models/torch/botorch_modular
creating build/lib/ax/models/torch/tests
copying ax/models/torch/tests/__init__.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_acquisition.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_covar_modules_argparse.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_input_transform_argparse.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_kernels.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_model.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_multi_fidelity.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_optimizer_argparse.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_outcome_transform_argparse.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_sebo.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_surrogate.py -> build/lib/ax/models/torch/tests
copying ax/models/torch/tests/test_utils.py -> build/lib/ax/models/torch/tests
creating build/lib/ax/models/torch/botorch_modular/input_constructors
copying ax/models/torch/botorch_modular/input_constructors/__init__.py -> build/lib/ax/models/torch/botorch_modular/input_constructors
copying ax/models/torch/botorch_modular/input_constructors/covar_modules.py -> build/lib/ax/models/torch/botorch_modular/input_constructors
copying ax/models/torch/botorch_modular/input_constructors/input_transforms.py -> build/lib/ax/models/torch/botorch_modular/input_constructors
copying ax/models/torch/botorch_modular/input_constructors/outcome_transform.py -> build/lib/ax/models/torch/botorch_modular/input_constructors
creating build/lib/ax/plot/css
copying ax/plot/css/__init__.py -> build/lib/ax/plot/css
creating build/lib/ax/plot/js
copying ax/plot/js/__init__.py -> build/lib/ax/plot/js
creating build/lib/ax/plot/tests
copying ax/plot/tests/__init__.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_contours.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_diagnostic.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_feature_importances.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_fitted_scatter.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_helper.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_parallel_coordinates.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_pareto_utils.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_slices.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_tile_fitted.py -> build/lib/ax/plot/tests
copying ax/plot/tests/test_traces.py -> build/lib/ax/plot/tests
creating build/lib/ax/plot/js/common
copying ax/plot/js/common/__init__.py -> build/lib/ax/plot/js/common
creating build/lib/ax/runners/tests
copying ax/runners/tests/__init__.py -> build/lib/ax/runners/tests
copying ax/runners/tests/test_single_running_trial_mixin.py -> build/lib/ax/runners/tests
copying ax/runners/tests/test_torchx.py -> build/lib/ax/runners/tests
creating build/lib/ax/service/tests
copying ax/service/tests/__init__.py -> build/lib/ax/service/tests
copying ax/service/tests/scheduler_test_utils.py -> build/lib/ax/service/tests
copying ax/service/tests/test_ax_client.py -> build/lib/ax/service/tests
copying ax/service/tests/test_best_point.py -> build/lib/ax/service/tests
copying ax/service/tests/test_best_point_utils.py -> build/lib/ax/service/tests
copying ax/service/tests/test_early_stopping.py -> build/lib/ax/service/tests
copying ax/service/tests/test_global_stopping.py -> build/lib/ax/service/tests
copying ax/service/tests/test_instantiation_utils.py -> build/lib/ax/service/tests
copying ax/service/tests/test_interactive_loop.py -> build/lib/ax/service/tests
copying ax/service/tests/test_managed_loop.py -> build/lib/ax/service/tests
copying ax/service/tests/test_report_utils.py -> build/lib/ax/service/tests
copying ax/service/tests/test_scheduler.py -> build/lib/ax/service/tests
copying ax/service/tests/test_with_db_settings_base.py -> build/lib/ax/service/tests
creating build/lib/ax/service/utils
copying ax/service/utils/__init__.py -> build/lib/ax/service/utils
copying ax/service/utils/best_point.py -> build/lib/ax/service/utils
copying ax/service/utils/best_point_mixin.py -> build/lib/ax/service/utils
copying ax/service/utils/early_stopping.py -> build/lib/ax/service/utils
copying ax/service/utils/instantiation.py -> build/lib/ax/service/utils
copying ax/service/utils/report_utils.py -> build/lib/ax/service/utils
copying ax/service/utils/scheduler_options.py -> build/lib/ax/service/utils
copying ax/service/utils/with_db_settings_base.py -> build/lib/ax/service/utils
creating build/lib/ax/storage/json_store
copying ax/storage/json_store/__init__.py -> build/lib/ax/storage/json_store
copying ax/storage/json_store/decoder.py -> build/lib/ax/storage/json_store
copying ax/storage/json_store/decoders.py -> build/lib/ax/storage/json_store
copying ax/storage/json_store/encoder.py -> build/lib/ax/storage/json_store
copying ax/storage/json_store/encoders.py -> build/lib/ax/storage/json_store
copying ax/storage/json_store/load.py -> build/lib/ax/storage/json_store
copying ax/storage/json_store/registry.py -> build/lib/ax/storage/json_store
copying ax/storage/json_store/save.py -> build/lib/ax/storage/json_store
creating build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/__init__.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/db.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/decoder.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/delete.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/encoder.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/json.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/load.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/reduced_state.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/save.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/sqa_classes.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/sqa_config.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/sqa_enum.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/structs.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/timestamp.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/utils.py -> build/lib/ax/storage/sqa_store
copying ax/storage/sqa_store/validation.py -> build/lib/ax/storage/sqa_store
creating build/lib/ax/storage/json_store/tests
copying ax/storage/json_store/tests/__init__.py -> build/lib/ax/storage/json_store/tests
copying ax/storage/json_store/tests/test_json_store.py -> build/lib/ax/storage/json_store/tests
creating build/lib/ax/storage/sqa_store/tests
copying ax/storage/sqa_store/tests/__init__.py -> build/lib/ax/storage/sqa_store/tests
copying ax/storage/sqa_store/tests/test_sqa_store.py -> build/lib/ax/storage/sqa_store/tests
copying ax/storage/sqa_store/tests/test_utils.py -> build/lib/ax/storage/sqa_store/tests
copying ax/storage/sqa_store/tests/utils.py -> build/lib/ax/storage/sqa_store/tests
creating build/lib/ax/utils/common
copying ax/utils/common/__init__.py -> build/lib/ax/utils/common
copying ax/utils/common/base.py -> build/lib/ax/utils/common
copying ax/utils/common/constants.py -> build/lib/ax/utils/common
copying ax/utils/common/decorator.py -> build/lib/ax/utils/common
copying ax/utils/common/docutils.py -> build/lib/ax/utils/common
copying ax/utils/common/equality.py -> build/lib/ax/utils/common
copying ax/utils/common/executils.py -> build/lib/ax/utils/common
copying ax/utils/common/kwargs.py -> build/lib/ax/utils/common
copying ax/utils/common/logger.py -> build/lib/ax/utils/common
copying ax/utils/common/mock.py -> build/lib/ax/utils/common
copying ax/utils/common/random.py -> build/lib/ax/utils/common
copying ax/utils/common/result.py -> build/lib/ax/utils/common
copying ax/utils/common/serialization.py -> build/lib/ax/utils/common
copying ax/utils/common/testutils.py -> build/lib/ax/utils/common
copying ax/utils/common/timeutils.py -> build/lib/ax/utils/common
copying ax/utils/common/typeutils.py -> build/lib/ax/utils/common
copying ax/utils/common/typeutils_nonnative.py -> build/lib/ax/utils/common
copying ax/utils/common/typeutils_torch.py -> build/lib/ax/utils/common
creating build/lib/ax/utils/flake8_plugins
copying ax/utils/flake8_plugins/__init__.py -> build/lib/ax/utils/flake8_plugins
copying ax/utils/flake8_plugins/docstring_checker.py -> build/lib/ax/utils/flake8_plugins
creating build/lib/ax/utils/measurement
copying ax/utils/measurement/__init__.py -> build/lib/ax/utils/measurement
copying ax/utils/measurement/synthetic_functions.py -> build/lib/ax/utils/measurement
creating build/lib/ax/utils/notebook
copying ax/utils/notebook/__init__.py -> build/lib/ax/utils/notebook
copying ax/utils/notebook/plotting.py -> build/lib/ax/utils/notebook
creating build/lib/ax/utils/report
copying ax/utils/report/__init__.py -> build/lib/ax/utils/report
copying ax/utils/report/render.py -> build/lib/ax/utils/report
creating build/lib/ax/utils/sensitivity
copying ax/utils/sensitivity/__init__.py -> build/lib/ax/utils/sensitivity
copying ax/utils/sensitivity/derivative_gp.py -> build/lib/ax/utils/sensitivity
copying ax/utils/sensitivity/derivative_measures.py -> build/lib/ax/utils/sensitivity
copying ax/utils/sensitivity/sobol_measures.py -> build/lib/ax/utils/sensitivity
creating build/lib/ax/utils/stats
copying ax/utils/stats/__init__.py -> build/lib/ax/utils/stats
copying ax/utils/stats/model_fit_stats.py -> build/lib/ax/utils/stats
copying ax/utils/stats/statstools.py -> build/lib/ax/utils/stats
creating build/lib/ax/utils/testing
copying ax/utils/testing/__init__.py -> build/lib/ax/utils/testing
copying ax/utils/testing/backend_scheduler.py -> build/lib/ax/utils/testing
copying ax/utils/testing/backend_simulator.py -> build/lib/ax/utils/testing
copying ax/utils/testing/benchmark_stubs.py -> build/lib/ax/utils/testing
copying ax/utils/testing/core_stubs.py -> build/lib/ax/utils/testing
copying ax/utils/testing/manifest.py -> build/lib/ax/utils/testing
copying ax/utils/testing/mock.py -> build/lib/ax/utils/testing
copying ax/utils/testing/modeling_stubs.py -> build/lib/ax/utils/testing
copying ax/utils/testing/test_init_files.py -> build/lib/ax/utils/testing
copying ax/utils/testing/torch_stubs.py -> build/lib/ax/utils/testing
copying ax/utils/testing/utils.py -> build/lib/ax/utils/testing
creating build/lib/ax/utils/tutorials
copying ax/utils/tutorials/__init__.py -> build/lib/ax/utils/tutorials
copying ax/utils/tutorials/cnn_utils.py -> build/lib/ax/utils/tutorials
creating build/lib/ax/utils/common/tests
copying ax/utils/common/tests/__init__.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_docutils.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_equality.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_executils.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_kwargutils.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_logger.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_random.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_result.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_serialization.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_testutils.py -> build/lib/ax/utils/common/tests
copying ax/utils/common/tests/test_typeutils.py -> build/lib/ax/utils/common/tests
creating build/lib/ax/utils/measurement/tests
copying ax/utils/measurement/tests/__init__.py -> build/lib/ax/utils/measurement/tests
copying ax/utils/measurement/tests/test_synthetic_functions.py -> build/lib/ax/utils/measurement/tests
creating build/lib/ax/utils/report/resources
copying ax/utils/report/resources/__init__.py -> build/lib/ax/utils/report/resources
creating build/lib/ax/utils/report/tests
copying ax/utils/report/tests/__init__.py -> build/lib/ax/utils/report/tests
copying ax/utils/report/tests/test_render.py -> build/lib/ax/utils/report/tests
creating build/lib/ax/utils/sensitivity/tests
copying ax/utils/sensitivity/tests/__init__.py -> build/lib/ax/utils/sensitivity/tests
copying ax/utils/sensitivity/tests/test_sensitivity.py -> build/lib/ax/utils/sensitivity/tests
creating build/lib/ax/utils/stats/tests
copying ax/utils/stats/tests/__init__.py -> build/lib/ax/utils/stats/tests
copying ax/utils/stats/tests/test_model_fit_stats.py -> build/lib/ax/utils/stats/tests
copying ax/utils/stats/tests/test_statstools.py -> build/lib/ax/utils/stats/tests
creating build/lib/ax/utils/testing/metrics
copying ax/utils/testing/metrics/__init__.py -> build/lib/ax/utils/testing/metrics
copying ax/utils/testing/metrics/backend_simulator_map.py -> build/lib/ax/utils/testing/metrics
copying ax/utils/testing/metrics/branin_backend_map.py -> build/lib/ax/utils/testing/metrics
creating build/lib/ax/utils/testing/tests
copying ax/utils/testing/tests/__init__.py -> build/lib/ax/utils/testing/tests
copying ax/utils/testing/tests/test_backend_simulator.py -> build/lib/ax/utils/testing/tests
copying ax/utils/testing/tests/test_utils.py -> build/lib/ax/utils/testing/tests
copying ax/plot/css/base.css -> build/lib/ax/plot/css
copying ax/plot/js/generic_plotly.js -> build/lib/ax/plot/js
copying ax/plot/js/common/css.js -> build/lib/ax/plot/js/common
copying ax/plot/js/common/helpers.js -> build/lib/ax/plot/js/common
copying ax/plot/js/common/plotly_offline.js -> build/lib/ax/plot/js/common
copying ax/plot/js/common/plotly_online.js -> build/lib/ax/plot/js/common
copying ax/plot/js/common/plotly_requires.js -> build/lib/ax/plot/js/common
copying ax/utils/report/resources/report.css -> build/lib/ax/utils/report/resources
copying ax/utils/report/resources/base_template.html -> build/lib/ax/utils/report/resources
copying ax/utils/report/resources/simple_template.html -> build/lib/ax/utils/report/resources
copying ax/utils/report/resources/sufficient_statistic.html -> build/lib/ax/utils/report/resources
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/ax
copying build/lib/ax/__init__.py -> build/bdist.linux-x86_64/wheel/ax
copying build/lib/ax/version.py -> build/bdist.linux-x86_64/wheel/ax
creating build/bdist.linux-x86_64/wheel/ax/benchmark
copying build/lib/ax/benchmark/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark
copying build/lib/ax/benchmark/benchmark.py -> build/bdist.linux-x86_64/wheel/ax/benchmark
copying build/lib/ax/benchmark/benchmark_method.py -> build/bdist.linux-x86_64/wheel/ax/benchmark
copying build/lib/ax/benchmark/benchmark_problem.py -> build/bdist.linux-x86_64/wheel/ax/benchmark
copying build/lib/ax/benchmark/benchmark_result.py -> build/bdist.linux-x86_64/wheel/ax/benchmark
creating build/bdist.linux-x86_64/wheel/ax/benchmark/methods
copying build/lib/ax/benchmark/methods/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/methods
copying build/lib/ax/benchmark/methods/modular_botorch.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/methods
copying build/lib/ax/benchmark/methods/sobol.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/methods
creating build/bdist.linux-x86_64/wheel/ax/benchmark/metrics
copying build/lib/ax/benchmark/metrics/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/metrics
copying build/lib/ax/benchmark/metrics/base.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/metrics
copying build/lib/ax/benchmark/metrics/benchmark.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/metrics
copying build/lib/ax/benchmark/metrics/jenatton.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/metrics
copying build/lib/ax/benchmark/metrics/utils.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/metrics
creating build/bdist.linux-x86_64/wheel/ax/benchmark/problems
copying build/lib/ax/benchmark/problems/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems
copying build/lib/ax/benchmark/problems/hd_embedding.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems
copying build/lib/ax/benchmark/problems/registry.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems
copying build/lib/ax/benchmark/problems/surrogate.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems
creating build/bdist.linux-x86_64/wheel/ax/benchmark/problems/hpo
copying build/lib/ax/benchmark/problems/hpo/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems/hpo
copying build/lib/ax/benchmark/problems/hpo/pytorch_cnn.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems/hpo
copying build/lib/ax/benchmark/problems/hpo/torchvision.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems/hpo
creating build/bdist.linux-x86_64/wheel/ax/benchmark/problems/synthetic
copying build/lib/ax/benchmark/problems/synthetic/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems/synthetic
creating build/bdist.linux-x86_64/wheel/ax/benchmark/problems/synthetic/discretized
copying build/lib/ax/benchmark/problems/synthetic/discretized/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems/synthetic/discretized
copying build/lib/ax/benchmark/problems/synthetic/discretized/mixed_integer.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems/synthetic/discretized
creating build/bdist.linux-x86_64/wheel/ax/benchmark/problems/synthetic/hss
copying build/lib/ax/benchmark/problems/synthetic/hss/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems/synthetic/hss
copying build/lib/ax/benchmark/problems/synthetic/hss/jenatton.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/problems/synthetic/hss
creating build/bdist.linux-x86_64/wheel/ax/benchmark/runners
copying build/lib/ax/benchmark/runners/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/runners
copying build/lib/ax/benchmark/runners/base.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/runners
copying build/lib/ax/benchmark/runners/botorch_test.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/runners
copying build/lib/ax/benchmark/runners/surrogate.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/runners
creating build/bdist.linux-x86_64/wheel/ax/benchmark/tests
copying build/lib/ax/benchmark/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests
copying build/lib/ax/benchmark/tests/test_benchmark.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests
copying build/lib/ax/benchmark/tests/test_benchmark_method.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests
copying build/lib/ax/benchmark/tests/test_benchmark_problem.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests
creating build/bdist.linux-x86_64/wheel/ax/benchmark/tests/methods
copying build/lib/ax/benchmark/tests/methods/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/methods
copying build/lib/ax/benchmark/tests/methods/test_methods.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/methods
creating build/bdist.linux-x86_64/wheel/ax/benchmark/tests/metrics
copying build/lib/ax/benchmark/tests/metrics/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/metrics
copying build/lib/ax/benchmark/tests/metrics/test_benchmark_metric.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/metrics
copying build/lib/ax/benchmark/tests/metrics/test_jennaton.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/metrics
creating build/bdist.linux-x86_64/wheel/ax/benchmark/tests/problems
copying build/lib/ax/benchmark/tests/problems/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/problems
copying build/lib/ax/benchmark/tests/problems/test_mixed_integer_problems.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/problems
copying build/lib/ax/benchmark/tests/problems/test_problem_storage.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/problems
copying build/lib/ax/benchmark/tests/problems/test_problems.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/problems
copying build/lib/ax/benchmark/tests/problems/test_surrogate_problems.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/problems
creating build/bdist.linux-x86_64/wheel/ax/benchmark/tests/runners
copying build/lib/ax/benchmark/tests/runners/__init__.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/runners
copying build/lib/ax/benchmark/tests/runners/test_botorch_test_problem.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/runners
copying build/lib/ax/benchmark/tests/runners/test_surrogate_runner.py -> build/bdist.linux-x86_64/wheel/ax/benchmark/tests/runners
creating build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/__init__.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/arm.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/base_trial.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/batch_trial.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/data.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/experiment.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/formatting_utils.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/generation_strategy_interface.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/generator_run.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/map_data.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/map_metric.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/metric.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/multi_type_experiment.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/objective.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/observation.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/optimization_config.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/outcome_constraint.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/parameter.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/parameter_constraint.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/parameter_distribution.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/risk_measures.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/runner.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/search_space.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/trial.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/types.py -> build/bdist.linux-x86_64/wheel/ax/core
copying build/lib/ax/core/utils.py -> build/bdist.linux-x86_64/wheel/ax/core
creating build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_arm.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_batch_trial.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_data.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_experiment.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_formatting_utils.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_generation_strategy_interface.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_generator_run.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_map_data.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_map_metric.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_metric.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_multi_type_experiment.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_objective.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_observation.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_optimization_config.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_outcome_constraint.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_parameter.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_parameter_constraint.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_parameter_distribution.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_risk_measures.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_runner.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_search_space.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_trial.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_types.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
copying build/lib/ax/core/tests/test_utils.py -> build/bdist.linux-x86_64/wheel/ax/core/tests
creating build/bdist.linux-x86_64/wheel/ax/early_stopping
copying build/lib/ax/early_stopping/__init__.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping
copying build/lib/ax/early_stopping/utils.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping
creating build/bdist.linux-x86_64/wheel/ax/early_stopping/strategies
copying build/lib/ax/early_stopping/strategies/__init__.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping/strategies
copying build/lib/ax/early_stopping/strategies/base.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping/strategies
copying build/lib/ax/early_stopping/strategies/logical.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping/strategies
copying build/lib/ax/early_stopping/strategies/percentile.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping/strategies
copying build/lib/ax/early_stopping/strategies/threshold.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping/strategies
creating build/bdist.linux-x86_64/wheel/ax/early_stopping/tests
copying build/lib/ax/early_stopping/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping/tests
copying build/lib/ax/early_stopping/tests/test_strategies.py -> build/bdist.linux-x86_64/wheel/ax/early_stopping/tests
creating build/bdist.linux-x86_64/wheel/ax/exceptions
copying build/lib/ax/exceptions/__init__.py -> build/bdist.linux-x86_64/wheel/ax/exceptions
copying build/lib/ax/exceptions/constants.py -> build/bdist.linux-x86_64/wheel/ax/exceptions
copying build/lib/ax/exceptions/core.py -> build/bdist.linux-x86_64/wheel/ax/exceptions
copying build/lib/ax/exceptions/data_provider.py -> build/bdist.linux-x86_64/wheel/ax/exceptions
copying build/lib/ax/exceptions/generation_strategy.py -> build/bdist.linux-x86_64/wheel/ax/exceptions
copying build/lib/ax/exceptions/model.py -> build/bdist.linux-x86_64/wheel/ax/exceptions
copying build/lib/ax/exceptions/storage.py -> build/bdist.linux-x86_64/wheel/ax/exceptions
creating build/bdist.linux-x86_64/wheel/ax/global_stopping
copying build/lib/ax/global_stopping/__init__.py -> build/bdist.linux-x86_64/wheel/ax/global_stopping
creating build/bdist.linux-x86_64/wheel/ax/global_stopping/strategies
copying build/lib/ax/global_stopping/strategies/__init__.py -> build/bdist.linux-x86_64/wheel/ax/global_stopping/strategies
copying build/lib/ax/global_stopping/strategies/base.py -> build/bdist.linux-x86_64/wheel/ax/global_stopping/strategies
copying build/lib/ax/global_stopping/strategies/improvement.py -> build/bdist.linux-x86_64/wheel/ax/global_stopping/strategies
creating build/bdist.linux-x86_64/wheel/ax/global_stopping/tests
copying build/lib/ax/global_stopping/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/global_stopping/tests
copying build/lib/ax/global_stopping/tests/test_strategies.py -> build/bdist.linux-x86_64/wheel/ax/global_stopping/tests
creating build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/__init__.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/botorch_test_problem.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/branin.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/branin_map.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/chemistry.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/curve.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/dict_lookup.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/factorial.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/hartmann6.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/l2norm.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/noisy_function.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/noisy_function_map.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/sklearn.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/tensorboard.py -> build/bdist.linux-x86_64/wheel/ax/metrics
copying build/lib/ax/metrics/torchx.py -> build/bdist.linux-x86_64/wheel/ax/metrics
creating build/bdist.linux-x86_64/wheel/ax/metrics/tests
copying build/lib/ax/metrics/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/metrics/tests
copying build/lib/ax/metrics/tests/test_chemistry.py -> build/bdist.linux-x86_64/wheel/ax/metrics/tests
copying build/lib/ax/metrics/tests/test_curve.py -> build/bdist.linux-x86_64/wheel/ax/metrics/tests
copying build/lib/ax/metrics/tests/test_dict_lookup.py -> build/bdist.linux-x86_64/wheel/ax/metrics/tests
copying build/lib/ax/metrics/tests/test_noisy_function.py -> build/bdist.linux-x86_64/wheel/ax/metrics/tests
copying build/lib/ax/metrics/tests/test_sklearn.py -> build/bdist.linux-x86_64/wheel/ax/metrics/tests
copying build/lib/ax/metrics/tests/test_tensorboard.py -> build/bdist.linux-x86_64/wheel/ax/metrics/tests
creating build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/__init__.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/base.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/cross_validation.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/discrete.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/dispatch_utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/external_generation_node.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/factory.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/generation_node.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/generation_strategy.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/map_torch.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/model_spec.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/modelbridge_utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/pairwise.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/prediction_utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/random.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/registry.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/torch.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
copying build/lib/ax/modelbridge/transition_criterion.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge
creating build/bdist.linux-x86_64/wheel/ax/modelbridge/strategies
copying build/lib/ax/modelbridge/strategies/__init__.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/strategies
copying build/lib/ax/modelbridge/strategies/alebo.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/strategies
copying build/lib/ax/modelbridge/strategies/rembo.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/strategies
creating build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_aepsych_criterion.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_alebo_strategy.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_base_modelbridge.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_cross_validation.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_discrete_modelbridge.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_dispatch_utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_external_generation_node.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_factory.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_generation_node.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_generation_strategy.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_hierarchical_search_space.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_map_torch_modelbridge.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_model_fit_metrics.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_model_spec.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_modelbridge_utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_pairwise_modelbridge.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_prediction_utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_random_modelbridge.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_registry.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_rembo_strategy.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_robust_modelbridge.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_torch_modelbridge.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_torch_moo_modelbridge.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_transform_utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_transition_criterion.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
copying build/lib/ax/modelbridge/tests/test_utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/tests
creating build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/__init__.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/base.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/cap_parameter.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/cast.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/centered_unit_x.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/choice_encode.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/convert_metric_names.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/deprecated_transform_mixin.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/derelativize.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/int_range_to_choice.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/int_to_float.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/inverse_gaussian_cdf_y.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/ivw.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/log.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/log_y.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/logit.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/map_unit_x.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/merge_repeated_measurements.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/metrics_as_task.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/one_hot.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/percentile_y.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/power_transform_y.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/relativize.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/remove_fixed.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/rounding.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/search_space_to_choice.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/search_space_to_float.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/standardize_y.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/stratified_standardize_y.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/task_encode.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/trial_as_task.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/unit_x.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/utils.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
copying build/lib/ax/modelbridge/transforms/winsorize.py -> build/bdist.linux-x86_64/wheel/ax/modelbridge/transforms
creating build/bdist.linux-x86_64/wheel/ax/models
copying build/lib/ax/models/__init__.py -> build/bdist.linux-x86_64/wheel/ax/models
copying build/lib/ax/models/base.py -> build/bdist.linux-x86_64/wheel/ax/models
copying build/lib/ax/models/discrete_base.py -> build/bdist.linux-x86_64/wheel/ax/models
copying build/lib/ax/models/model_utils.py -> build/bdist.linux-x86_64/wheel/ax/models
copying build/lib/ax/models/torch_base.py -> build/bdist.linux-x86_64/wheel/ax/models
copying build/lib/ax/models/types.py -> build/bdist.linux-x86_64/wheel/ax/models
copying build/lib/ax/models/winsorization_config.py -> build/bdist.linux-x86_64/wheel/ax/models
creating build/bdist.linux-x86_64/wheel/ax/models/discrete
copying build/lib/ax/models/discrete/__init__.py -> build/bdist.linux-x86_64/wheel/ax/models/discrete
copying build/lib/ax/models/discrete/eb_thompson.py -> build/bdist.linux-x86_64/wheel/ax/models/discrete
copying build/lib/ax/models/discrete/full_factorial.py -> build/bdist.linux-x86_64/wheel/ax/models/discrete
copying build/lib/ax/models/discrete/thompson.py -> build/bdist.linux-x86_64/wheel/ax/models/discrete
creating build/bdist.linux-x86_64/wheel/ax/models/random
copying build/lib/ax/models/random/__init__.py -> build/bdist.linux-x86_64/wheel/ax/models/random
copying build/lib/ax/models/random/alebo_initializer.py -> build/bdist.linux-x86_64/wheel/ax/models/random
copying build/lib/ax/models/random/base.py -> build/bdist.linux-x86_64/wheel/ax/models/random
copying build/lib/ax/models/random/rembo_initializer.py -> build/bdist.linux-x86_64/wheel/ax/models/random
copying build/lib/ax/models/random/sobol.py -> build/bdist.linux-x86_64/wheel/ax/models/random
copying build/lib/ax/models/random/uniform.py -> build/bdist.linux-x86_64/wheel/ax/models/random
creating build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_alebo.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_alebo_initializer.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_base.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_botorch_defaults.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_botorch_kg.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_botorch_mes.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_botorch_model.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_botorch_moo_defaults.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_botorch_moo_model.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_cbo_lcea.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_cbo_lcem.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_cbo_sac.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_discrete.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_eb_thompson.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_full_factorial.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_fully_bayesian.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_model_utils.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_posterior_mean.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_random.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_randomforest.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_rembo.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_rembo_initializer.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_sobol.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_thompson.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_torch.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_torch_model_utils.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_torch_utils.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
copying build/lib/ax/models/tests/test_uniform.py -> build/bdist.linux-x86_64/wheel/ax/models/tests
creating build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/__init__.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/alebo.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/botorch.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/botorch_defaults.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/botorch_kg.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/botorch_mes.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/botorch_moo.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/botorch_moo_defaults.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/cbo_lcea.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/cbo_lcem.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/cbo_sac.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/frontier_utils.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/fully_bayesian.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/fully_bayesian_model_utils.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/posterior_mean.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/randomforest.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/rembo.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
copying build/lib/ax/models/torch/utils.py -> build/bdist.linux-x86_64/wheel/ax/models/torch
creating build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/__init__.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/acquisition.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/kernels.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/list_surrogate.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/model.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/multi_fidelity.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/optimizer_argparse.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/sebo.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/surrogate.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
copying build/lib/ax/models/torch/botorch_modular/utils.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular
creating build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular/input_constructors
copying build/lib/ax/models/torch/botorch_modular/input_constructors/__init__.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular/input_constructors
copying build/lib/ax/models/torch/botorch_modular/input_constructors/covar_modules.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular/input_constructors
copying build/lib/ax/models/torch/botorch_modular/input_constructors/input_transforms.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular/input_constructors
copying build/lib/ax/models/torch/botorch_modular/input_constructors/outcome_transform.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/botorch_modular/input_constructors
creating build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_acquisition.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_covar_modules_argparse.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_input_transform_argparse.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_kernels.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_model.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_multi_fidelity.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_optimizer_argparse.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_outcome_transform_argparse.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_sebo.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_surrogate.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
copying build/lib/ax/models/torch/tests/test_utils.py -> build/bdist.linux-x86_64/wheel/ax/models/torch/tests
creating build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/__init__.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/bandit_rollout.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/base.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/color.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/contour.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/diagnostic.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/feature_importances.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/helper.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/marginal_effects.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/parallel_coordinates.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/pareto_frontier.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/pareto_utils.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/render.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/scatter.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/slice.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/table_view.py -> build/bdist.linux-x86_64/wheel/ax/plot
copying build/lib/ax/plot/trace.py -> build/bdist.linux-x86_64/wheel/ax/plot
creating build/bdist.linux-x86_64/wheel/ax/plot/css
copying build/lib/ax/plot/css/__init__.py -> build/bdist.linux-x86_64/wheel/ax/plot/css
copying build/lib/ax/plot/css/base.css -> build/bdist.linux-x86_64/wheel/ax/plot/css
creating build/bdist.linux-x86_64/wheel/ax/plot/js
copying build/lib/ax/plot/js/__init__.py -> build/bdist.linux-x86_64/wheel/ax/plot/js
creating build/bdist.linux-x86_64/wheel/ax/plot/js/common
copying build/lib/ax/plot/js/common/__init__.py -> build/bdist.linux-x86_64/wheel/ax/plot/js/common
copying build/lib/ax/plot/js/common/css.js -> build/bdist.linux-x86_64/wheel/ax/plot/js/common
copying build/lib/ax/plot/js/common/helpers.js -> build/bdist.linux-x86_64/wheel/ax/plot/js/common
copying build/lib/ax/plot/js/common/plotly_offline.js -> build/bdist.linux-x86_64/wheel/ax/plot/js/common
copying build/lib/ax/plot/js/common/plotly_online.js -> build/bdist.linux-x86_64/wheel/ax/plot/js/common
copying build/lib/ax/plot/js/common/plotly_requires.js -> build/bdist.linux-x86_64/wheel/ax/plot/js/common
copying build/lib/ax/plot/js/generic_plotly.js -> build/bdist.linux-x86_64/wheel/ax/plot/js
creating build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_contours.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_diagnostic.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_feature_importances.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_fitted_scatter.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_helper.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_parallel_coordinates.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_pareto_utils.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_slices.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_tile_fitted.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
copying build/lib/ax/plot/tests/test_traces.py -> build/bdist.linux-x86_64/wheel/ax/plot/tests
creating build/bdist.linux-x86_64/wheel/ax/runners
copying build/lib/ax/runners/__init__.py -> build/bdist.linux-x86_64/wheel/ax/runners
copying build/lib/ax/runners/simulated_backend.py -> build/bdist.linux-x86_64/wheel/ax/runners
copying build/lib/ax/runners/single_running_trial_mixin.py -> build/bdist.linux-x86_64/wheel/ax/runners
copying build/lib/ax/runners/synthetic.py -> build/bdist.linux-x86_64/wheel/ax/runners
copying build/lib/ax/runners/torchx.py -> build/bdist.linux-x86_64/wheel/ax/runners
creating build/bdist.linux-x86_64/wheel/ax/runners/tests
copying build/lib/ax/runners/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/runners/tests
copying build/lib/ax/runners/tests/test_single_running_trial_mixin.py -> build/bdist.linux-x86_64/wheel/ax/runners/tests
copying build/lib/ax/runners/tests/test_torchx.py -> build/bdist.linux-x86_64/wheel/ax/runners/tests
creating build/bdist.linux-x86_64/wheel/ax/service
copying build/lib/ax/service/__init__.py -> build/bdist.linux-x86_64/wheel/ax/service
copying build/lib/ax/service/ax_client.py -> build/bdist.linux-x86_64/wheel/ax/service
copying build/lib/ax/service/interactive_loop.py -> build/bdist.linux-x86_64/wheel/ax/service
copying build/lib/ax/service/managed_loop.py -> build/bdist.linux-x86_64/wheel/ax/service
copying build/lib/ax/service/scheduler.py -> build/bdist.linux-x86_64/wheel/ax/service
creating build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/scheduler_test_utils.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_ax_client.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_best_point.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_best_point_utils.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_early_stopping.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_global_stopping.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_instantiation_utils.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_interactive_loop.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_managed_loop.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_report_utils.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_scheduler.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
copying build/lib/ax/service/tests/test_with_db_settings_base.py -> build/bdist.linux-x86_64/wheel/ax/service/tests
creating build/bdist.linux-x86_64/wheel/ax/service/utils
copying build/lib/ax/service/utils/__init__.py -> build/bdist.linux-x86_64/wheel/ax/service/utils
copying build/lib/ax/service/utils/best_point.py -> build/bdist.linux-x86_64/wheel/ax/service/utils
copying build/lib/ax/service/utils/best_point_mixin.py -> build/bdist.linux-x86_64/wheel/ax/service/utils
copying build/lib/ax/service/utils/early_stopping.py -> build/bdist.linux-x86_64/wheel/ax/service/utils
copying build/lib/ax/service/utils/instantiation.py -> build/bdist.linux-x86_64/wheel/ax/service/utils
copying build/lib/ax/service/utils/report_utils.py -> build/bdist.linux-x86_64/wheel/ax/service/utils
copying build/lib/ax/service/utils/scheduler_options.py -> build/bdist.linux-x86_64/wheel/ax/service/utils
copying build/lib/ax/service/utils/with_db_settings_base.py -> build/bdist.linux-x86_64/wheel/ax/service/utils
creating build/bdist.linux-x86_64/wheel/ax/storage
copying build/lib/ax/storage/__init__.py -> build/bdist.linux-x86_64/wheel/ax/storage
copying build/lib/ax/storage/botorch_modular_registry.py -> build/bdist.linux-x86_64/wheel/ax/storage
copying build/lib/ax/storage/metric_registry.py -> build/bdist.linux-x86_64/wheel/ax/storage
copying build/lib/ax/storage/registry_bundle.py -> build/bdist.linux-x86_64/wheel/ax/storage
copying build/lib/ax/storage/runner_registry.py -> build/bdist.linux-x86_64/wheel/ax/storage
copying build/lib/ax/storage/transform_registry.py -> build/bdist.linux-x86_64/wheel/ax/storage
copying build/lib/ax/storage/utils.py -> build/bdist.linux-x86_64/wheel/ax/storage
creating build/bdist.linux-x86_64/wheel/ax/storage/json_store
copying build/lib/ax/storage/json_store/__init__.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store
copying build/lib/ax/storage/json_store/decoder.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store
copying build/lib/ax/storage/json_store/decoders.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store
copying build/lib/ax/storage/json_store/encoder.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store
copying build/lib/ax/storage/json_store/encoders.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store
copying build/lib/ax/storage/json_store/load.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store
copying build/lib/ax/storage/json_store/registry.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store
copying build/lib/ax/storage/json_store/save.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store
creating build/bdist.linux-x86_64/wheel/ax/storage/json_store/tests
copying build/lib/ax/storage/json_store/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store/tests
copying build/lib/ax/storage/json_store/tests/test_json_store.py -> build/bdist.linux-x86_64/wheel/ax/storage/json_store/tests
creating build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/__init__.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/db.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/decoder.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/delete.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/encoder.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/json.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/load.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/reduced_state.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/save.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/sqa_classes.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/sqa_config.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/sqa_enum.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/structs.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/timestamp.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/utils.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
copying build/lib/ax/storage/sqa_store/validation.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store
creating build/bdist.linux-x86_64/wheel/ax/storage/sqa_store/tests
copying build/lib/ax/storage/sqa_store/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store/tests
copying build/lib/ax/storage/sqa_store/tests/test_sqa_store.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store/tests
copying build/lib/ax/storage/sqa_store/tests/test_utils.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store/tests
copying build/lib/ax/storage/sqa_store/tests/utils.py -> build/bdist.linux-x86_64/wheel/ax/storage/sqa_store/tests
creating build/bdist.linux-x86_64/wheel/ax/utils
copying build/lib/ax/utils/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils
creating build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/base.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/constants.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/decorator.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/docutils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/equality.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/executils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/kwargs.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/logger.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/mock.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/random.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/result.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/serialization.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/testutils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/timeutils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/typeutils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/typeutils_nonnative.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
copying build/lib/ax/utils/common/typeutils_torch.py -> build/bdist.linux-x86_64/wheel/ax/utils/common
creating build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_docutils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_equality.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_executils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_kwargutils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_logger.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_random.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_result.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_serialization.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_testutils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
copying build/lib/ax/utils/common/tests/test_typeutils.py -> build/bdist.linux-x86_64/wheel/ax/utils/common/tests
creating build/bdist.linux-x86_64/wheel/ax/utils/flake8_plugins
copying build/lib/ax/utils/flake8_plugins/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/flake8_plugins
copying build/lib/ax/utils/flake8_plugins/docstring_checker.py -> build/bdist.linux-x86_64/wheel/ax/utils/flake8_plugins
creating build/bdist.linux-x86_64/wheel/ax/utils/measurement
copying build/lib/ax/utils/measurement/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/measurement
copying build/lib/ax/utils/measurement/synthetic_functions.py -> build/bdist.linux-x86_64/wheel/ax/utils/measurement
creating build/bdist.linux-x86_64/wheel/ax/utils/measurement/tests
copying build/lib/ax/utils/measurement/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/measurement/tests
copying build/lib/ax/utils/measurement/tests/test_synthetic_functions.py -> build/bdist.linux-x86_64/wheel/ax/utils/measurement/tests
creating build/bdist.linux-x86_64/wheel/ax/utils/notebook
copying build/lib/ax/utils/notebook/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/notebook
copying build/lib/ax/utils/notebook/plotting.py -> build/bdist.linux-x86_64/wheel/ax/utils/notebook
creating build/bdist.linux-x86_64/wheel/ax/utils/report
copying build/lib/ax/utils/report/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/report
copying build/lib/ax/utils/report/render.py -> build/bdist.linux-x86_64/wheel/ax/utils/report
creating build/bdist.linux-x86_64/wheel/ax/utils/report/resources
copying build/lib/ax/utils/report/resources/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/report/resources
copying build/lib/ax/utils/report/resources/report.css -> build/bdist.linux-x86_64/wheel/ax/utils/report/resources
copying build/lib/ax/utils/report/resources/base_template.html -> build/bdist.linux-x86_64/wheel/ax/utils/report/resources
copying build/lib/ax/utils/report/resources/simple_template.html -> build/bdist.linux-x86_64/wheel/ax/utils/report/resources
copying build/lib/ax/utils/report/resources/sufficient_statistic.html -> build/bdist.linux-x86_64/wheel/ax/utils/report/resources
creating build/bdist.linux-x86_64/wheel/ax/utils/report/tests
copying build/lib/ax/utils/report/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/report/tests
copying build/lib/ax/utils/report/tests/test_render.py -> build/bdist.linux-x86_64/wheel/ax/utils/report/tests
creating build/bdist.linux-x86_64/wheel/ax/utils/sensitivity
copying build/lib/ax/utils/sensitivity/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/sensitivity
copying build/lib/ax/utils/sensitivity/derivative_gp.py -> build/bdist.linux-x86_64/wheel/ax/utils/sensitivity
copying build/lib/ax/utils/sensitivity/derivative_measures.py -> build/bdist.linux-x86_64/wheel/ax/utils/sensitivity
copying build/lib/ax/utils/sensitivity/sobol_measures.py -> build/bdist.linux-x86_64/wheel/ax/utils/sensitivity
creating build/bdist.linux-x86_64/wheel/ax/utils/sensitivity/tests
copying build/lib/ax/utils/sensitivity/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/sensitivity/tests
copying build/lib/ax/utils/sensitivity/tests/test_sensitivity.py -> build/bdist.linux-x86_64/wheel/ax/utils/sensitivity/tests
creating build/bdist.linux-x86_64/wheel/ax/utils/stats
copying build/lib/ax/utils/stats/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/stats
copying build/lib/ax/utils/stats/model_fit_stats.py -> build/bdist.linux-x86_64/wheel/ax/utils/stats
copying build/lib/ax/utils/stats/statstools.py -> build/bdist.linux-x86_64/wheel/ax/utils/stats
creating build/bdist.linux-x86_64/wheel/ax/utils/stats/tests
copying build/lib/ax/utils/stats/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/stats/tests
copying build/lib/ax/utils/stats/tests/test_model_fit_stats.py -> build/bdist.linux-x86_64/wheel/ax/utils/stats/tests
copying build/lib/ax/utils/stats/tests/test_statstools.py -> build/bdist.linux-x86_64/wheel/ax/utils/stats/tests
creating build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/backend_scheduler.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/backend_simulator.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/benchmark_stubs.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/core_stubs.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/manifest.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/mock.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/modeling_stubs.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/test_init_files.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/torch_stubs.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
copying build/lib/ax/utils/testing/utils.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing
creating build/bdist.linux-x86_64/wheel/ax/utils/testing/metrics
copying build/lib/ax/utils/testing/metrics/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing/metrics
copying build/lib/ax/utils/testing/metrics/backend_simulator_map.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing/metrics
copying build/lib/ax/utils/testing/metrics/branin_backend_map.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing/metrics
creating build/bdist.linux-x86_64/wheel/ax/utils/testing/tests
copying build/lib/ax/utils/testing/tests/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing/tests
copying build/lib/ax/utils/testing/tests/test_backend_simulator.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing/tests
copying build/lib/ax/utils/testing/tests/test_utils.py -> build/bdist.linux-x86_64/wheel/ax/utils/testing/tests
creating build/bdist.linux-x86_64/wheel/ax/utils/tutorials
copying build/lib/ax/utils/tutorials/__init__.py -> build/bdist.linux-x86_64/wheel/ax/utils/tutorials
copying build/lib/ax/utils/tutorials/cnn_utils.py -> build/bdist.linux-x86_64/wheel/ax/utils/tutorials
running install_egg_info
running egg_info
creating ax_platform.egg-info
writing ax_platform.egg-info/PKG-INFO
writing dependency_links to ax_platform.egg-info/dependency_links.txt
writing requirements to ax_platform.egg-info/requires.txt
writing top-level names to ax_platform.egg-info/top_level.txt
writing manifest file 'ax_platform.egg-info/SOURCES.txt'
reading manifest file 'ax_platform.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'ax_platform.egg-info/SOURCES.txt'
Copying ax_platform.egg-info to build/bdist.linux-x86_64/wheel/ax_platform-0.4.0-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/ax_platform-0.4.0.dist-info/WHEEL
creating '/build/source/dist/.tmp-h8t9s1it/ax_platform-0.4.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'ax/__init__.py'
adding 'ax/version.py'
adding 'ax/benchmark/__init__.py'
adding 'ax/benchmark/benchmark.py'
adding 'ax/benchmark/benchmark_method.py'
adding 'ax/benchmark/benchmark_problem.py'
adding 'ax/benchmark/benchmark_result.py'
adding 'ax/benchmark/methods/__init__.py'
adding 'ax/benchmark/methods/modular_botorch.py'
adding 'ax/benchmark/methods/sobol.py'
adding 'ax/benchmark/metrics/__init__.py'
adding 'ax/benchmark/metrics/base.py'
adding 'ax/benchmark/metrics/benchmark.py'
adding 'ax/benchmark/metrics/jenatton.py'
adding 'ax/benchmark/metrics/utils.py'
adding 'ax/benchmark/problems/__init__.py'
adding 'ax/benchmark/problems/hd_embedding.py'
adding 'ax/benchmark/problems/registry.py'
adding 'ax/benchmark/problems/surrogate.py'
adding 'ax/benchmark/problems/hpo/__init__.py'
adding 'ax/benchmark/problems/hpo/pytorch_cnn.py'
adding 'ax/benchmark/problems/hpo/torchvision.py'
adding 'ax/benchmark/problems/synthetic/__init__.py'
adding 'ax/benchmark/problems/synthetic/discretized/__init__.py'
adding 'ax/benchmark/problems/synthetic/discretized/mixed_integer.py'
adding 'ax/benchmark/problems/synthetic/hss/__init__.py'
adding 'ax/benchmark/problems/synthetic/hss/jenatton.py'
adding 'ax/benchmark/runners/__init__.py'
adding 'ax/benchmark/runners/base.py'
adding 'ax/benchmark/runners/botorch_test.py'
adding 'ax/benchmark/runners/surrogate.py'
adding 'ax/benchmark/tests/__init__.py'
adding 'ax/benchmark/tests/test_benchmark.py'
adding 'ax/benchmark/tests/test_benchmark_method.py'
adding 'ax/benchmark/tests/test_benchmark_problem.py'
adding 'ax/benchmark/tests/methods/__init__.py'
adding 'ax/benchmark/tests/methods/test_methods.py'
adding 'ax/benchmark/tests/metrics/__init__.py'
adding 'ax/benchmark/tests/metrics/test_benchmark_metric.py'
adding 'ax/benchmark/tests/metrics/test_jennaton.py'
adding 'ax/benchmark/tests/problems/__init__.py'
adding 'ax/benchmark/tests/problems/test_mixed_integer_problems.py'
adding 'ax/benchmark/tests/problems/test_problem_storage.py'
adding 'ax/benchmark/tests/problems/test_problems.py'
adding 'ax/benchmark/tests/problems/test_surrogate_problems.py'
adding 'ax/benchmark/tests/runners/__init__.py'
adding 'ax/benchmark/tests/runners/test_botorch_test_problem.py'
adding 'ax/benchmark/tests/runners/test_surrogate_runner.py'
adding 'ax/core/__init__.py'
adding 'ax/core/arm.py'
adding 'ax/core/base_trial.py'
adding 'ax/core/batch_trial.py'
adding 'ax/core/data.py'
adding 'ax/core/experiment.py'
adding 'ax/core/formatting_utils.py'
adding 'ax/core/generation_strategy_interface.py'
adding 'ax/core/generator_run.py'
adding 'ax/core/map_data.py'
adding 'ax/core/map_metric.py'
adding 'ax/core/metric.py'
adding 'ax/core/multi_type_experiment.py'
adding 'ax/core/objective.py'
adding 'ax/core/observation.py'
adding 'ax/core/optimization_config.py'
adding 'ax/core/outcome_constraint.py'
adding 'ax/core/parameter.py'
adding 'ax/core/parameter_constraint.py'
adding 'ax/core/parameter_distribution.py'
adding 'ax/core/risk_measures.py'
adding 'ax/core/runner.py'
adding 'ax/core/search_space.py'
adding 'ax/core/trial.py'
adding 'ax/core/types.py'
adding 'ax/core/utils.py'
adding 'ax/core/tests/__init__.py'
adding 'ax/core/tests/test_arm.py'
adding 'ax/core/tests/test_batch_trial.py'
adding 'ax/core/tests/test_data.py'
adding 'ax/core/tests/test_experiment.py'
adding 'ax/core/tests/test_formatting_utils.py'
adding 'ax/core/tests/test_generation_strategy_interface.py'
adding 'ax/core/tests/test_generator_run.py'
adding 'ax/core/tests/test_map_data.py'
adding 'ax/core/tests/test_map_metric.py'
adding 'ax/core/tests/test_metric.py'
adding 'ax/core/tests/test_multi_type_experiment.py'
adding 'ax/core/tests/test_objective.py'
adding 'ax/core/tests/test_observation.py'
adding 'ax/core/tests/test_optimization_config.py'
adding 'ax/core/tests/test_outcome_constraint.py'
adding 'ax/core/tests/test_parameter.py'
adding 'ax/core/tests/test_parameter_constraint.py'
adding 'ax/core/tests/test_parameter_distribution.py'
adding 'ax/core/tests/test_risk_measures.py'
adding 'ax/core/tests/test_runner.py'
adding 'ax/core/tests/test_search_space.py'
adding 'ax/core/tests/test_trial.py'
adding 'ax/core/tests/test_types.py'
adding 'ax/core/tests/test_utils.py'
adding 'ax/early_stopping/__init__.py'
adding 'ax/early_stopping/utils.py'
adding 'ax/early_stopping/strategies/__init__.py'
adding 'ax/early_stopping/strategies/base.py'
adding 'ax/early_stopping/strategies/logical.py'
adding 'ax/early_stopping/strategies/percentile.py'
adding 'ax/early_stopping/strategies/threshold.py'
adding 'ax/early_stopping/tests/__init__.py'
adding 'ax/early_stopping/tests/test_strategies.py'
adding 'ax/exceptions/__init__.py'
adding 'ax/exceptions/constants.py'
adding 'ax/exceptions/core.py'
adding 'ax/exceptions/data_provider.py'
adding 'ax/exceptions/generation_strategy.py'
adding 'ax/exceptions/model.py'
adding 'ax/exceptions/storage.py'
adding 'ax/global_stopping/__init__.py'
adding 'ax/global_stopping/strategies/__init__.py'
adding 'ax/global_stopping/strategies/base.py'
adding 'ax/global_stopping/strategies/improvement.py'
adding 'ax/global_stopping/tests/__init__.py'
adding 'ax/global_stopping/tests/test_strategies.py'
adding 'ax/metrics/__init__.py'
adding 'ax/metrics/botorch_test_problem.py'
adding 'ax/metrics/branin.py'
adding 'ax/metrics/branin_map.py'
adding 'ax/metrics/chemistry.py'
adding 'ax/metrics/curve.py'
adding 'ax/metrics/dict_lookup.py'
adding 'ax/metrics/factorial.py'
adding 'ax/metrics/hartmann6.py'
adding 'ax/metrics/l2norm.py'
adding 'ax/metrics/noisy_function.py'
adding 'ax/metrics/noisy_function_map.py'
adding 'ax/metrics/sklearn.py'
adding 'ax/metrics/tensorboard.py'
adding 'ax/metrics/torchx.py'
adding 'ax/metrics/tests/__init__.py'
adding 'ax/metrics/tests/test_chemistry.py'
adding 'ax/metrics/tests/test_curve.py'
adding 'ax/metrics/tests/test_dict_lookup.py'
adding 'ax/metrics/tests/test_noisy_function.py'
adding 'ax/metrics/tests/test_sklearn.py'
adding 'ax/metrics/tests/test_tensorboard.py'
adding 'ax/modelbridge/__init__.py'
adding 'ax/modelbridge/base.py'
adding 'ax/modelbridge/cross_validation.py'
adding 'ax/modelbridge/discrete.py'
adding 'ax/modelbridge/dispatch_utils.py'
adding 'ax/modelbridge/external_generation_node.py'
adding 'ax/modelbridge/factory.py'
adding 'ax/modelbridge/generation_node.py'
adding 'ax/modelbridge/generation_strategy.py'
adding 'ax/modelbridge/map_torch.py'
adding 'ax/modelbridge/model_spec.py'
adding 'ax/modelbridge/modelbridge_utils.py'
adding 'ax/modelbridge/pairwise.py'
adding 'ax/modelbridge/prediction_utils.py'
adding 'ax/modelbridge/random.py'
adding 'ax/modelbridge/registry.py'
adding 'ax/modelbridge/torch.py'
adding 'ax/modelbridge/transition_criterion.py'
adding 'ax/modelbridge/strategies/__init__.py'
adding 'ax/modelbridge/strategies/alebo.py'
adding 'ax/modelbridge/strategies/rembo.py'
adding 'ax/modelbridge/tests/__init__.py'
adding 'ax/modelbridge/tests/test_aepsych_criterion.py'
adding 'ax/modelbridge/tests/test_alebo_strategy.py'
adding 'ax/modelbridge/tests/test_base_modelbridge.py'
adding 'ax/modelbridge/tests/test_cross_validation.py'
adding 'ax/modelbridge/tests/test_discrete_modelbridge.py'
adding 'ax/modelbridge/tests/test_dispatch_utils.py'
adding 'ax/modelbridge/tests/test_external_generation_node.py'
adding 'ax/modelbridge/tests/test_factory.py'
adding 'ax/modelbridge/tests/test_generation_node.py'
adding 'ax/modelbridge/tests/test_generation_strategy.py'
adding 'ax/modelbridge/tests/test_hierarchical_search_space.py'
adding 'ax/modelbridge/tests/test_map_torch_modelbridge.py'
adding 'ax/modelbridge/tests/test_model_fit_metrics.py'
adding 'ax/modelbridge/tests/test_model_spec.py'
adding 'ax/modelbridge/tests/test_modelbridge_utils.py'
adding 'ax/modelbridge/tests/test_pairwise_modelbridge.py'
adding 'ax/modelbridge/tests/test_prediction_utils.py'
adding 'ax/modelbridge/tests/test_random_modelbridge.py'
adding 'ax/modelbridge/tests/test_registry.py'
adding 'ax/modelbridge/tests/test_rembo_strategy.py'
adding 'ax/modelbridge/tests/test_robust_modelbridge.py'
adding 'ax/modelbridge/tests/test_torch_modelbridge.py'
adding 'ax/modelbridge/tests/test_torch_moo_modelbridge.py'
adding 'ax/modelbridge/tests/test_transform_utils.py'
adding 'ax/modelbridge/tests/test_transition_criterion.py'
adding 'ax/modelbridge/tests/test_utils.py'
adding 'ax/modelbridge/transforms/__init__.py'
adding 'ax/modelbridge/transforms/base.py'
adding 'ax/modelbridge/transforms/cap_parameter.py'
adding 'ax/modelbridge/transforms/cast.py'
adding 'ax/modelbridge/transforms/centered_unit_x.py'
adding 'ax/modelbridge/transforms/choice_encode.py'
adding 'ax/modelbridge/transforms/convert_metric_names.py'
adding 'ax/modelbridge/transforms/deprecated_transform_mixin.py'
adding 'ax/modelbridge/transforms/derelativize.py'
adding 'ax/modelbridge/transforms/int_range_to_choice.py'
adding 'ax/modelbridge/transforms/int_to_float.py'
adding 'ax/modelbridge/transforms/inverse_gaussian_cdf_y.py'
adding 'ax/modelbridge/transforms/ivw.py'
adding 'ax/modelbridge/transforms/log.py'
adding 'ax/modelbridge/transforms/log_y.py'
adding 'ax/modelbridge/transforms/logit.py'
adding 'ax/modelbridge/transforms/map_unit_x.py'
adding 'ax/modelbridge/transforms/merge_repeated_measurements.py'
adding 'ax/modelbridge/transforms/metrics_as_task.py'
adding 'ax/modelbridge/transforms/one_hot.py'
adding 'ax/modelbridge/transforms/percentile_y.py'
adding 'ax/modelbridge/transforms/power_transform_y.py'
adding 'ax/modelbridge/transforms/relativize.py'
adding 'ax/modelbridge/transforms/remove_fixed.py'
adding 'ax/modelbridge/transforms/rounding.py'
adding 'ax/modelbridge/transforms/search_space_to_choice.py'
adding 'ax/modelbridge/transforms/search_space_to_float.py'
adding 'ax/modelbridge/transforms/standardize_y.py'
adding 'ax/modelbridge/transforms/stratified_standardize_y.py'
adding 'ax/modelbridge/transforms/task_encode.py'
adding 'ax/modelbridge/transforms/trial_as_task.py'
adding 'ax/modelbridge/transforms/unit_x.py'
adding 'ax/modelbridge/transforms/utils.py'
adding 'ax/modelbridge/transforms/winsorize.py'
adding 'ax/models/__init__.py'
adding 'ax/models/base.py'
adding 'ax/models/discrete_base.py'
adding 'ax/models/model_utils.py'
adding 'ax/models/torch_base.py'
adding 'ax/models/types.py'
adding 'ax/models/winsorization_config.py'
adding 'ax/models/discrete/__init__.py'
adding 'ax/models/discrete/eb_thompson.py'
adding 'ax/models/discrete/full_factorial.py'
adding 'ax/models/discrete/thompson.py'
adding 'ax/models/random/__init__.py'
adding 'ax/models/random/alebo_initializer.py'
adding 'ax/models/random/base.py'
adding 'ax/models/random/rembo_initializer.py'
adding 'ax/models/random/sobol.py'
adding 'ax/models/random/uniform.py'
adding 'ax/models/tests/__init__.py'
adding 'ax/models/tests/test_alebo.py'
adding 'ax/models/tests/test_alebo_initializer.py'
adding 'ax/models/tests/test_base.py'
adding 'ax/models/tests/test_botorch_defaults.py'
adding 'ax/models/tests/test_botorch_kg.py'
adding 'ax/models/tests/test_botorch_mes.py'
adding 'ax/models/tests/test_botorch_model.py'
adding 'ax/models/tests/test_botorch_moo_defaults.py'
adding 'ax/models/tests/test_botorch_moo_model.py'
adding 'ax/models/tests/test_cbo_lcea.py'
adding 'ax/models/tests/test_cbo_lcem.py'
adding 'ax/models/tests/test_cbo_sac.py'
adding 'ax/models/tests/test_discrete.py'
adding 'ax/models/tests/test_eb_thompson.py'
adding 'ax/models/tests/test_full_factorial.py'
adding 'ax/models/tests/test_fully_bayesian.py'
adding 'ax/models/tests/test_model_utils.py'
adding 'ax/models/tests/test_posterior_mean.py'
adding 'ax/models/tests/test_random.py'
adding 'ax/models/tests/test_randomforest.py'
adding 'ax/models/tests/test_rembo.py'
adding 'ax/models/tests/test_rembo_initializer.py'
adding 'ax/models/tests/test_sobol.py'
adding 'ax/models/tests/test_thompson.py'
adding 'ax/models/tests/test_torch.py'
adding 'ax/models/tests/test_torch_model_utils.py'
adding 'ax/models/tests/test_torch_utils.py'
adding 'ax/models/tests/test_uniform.py'
adding 'ax/models/torch/__init__.py'
adding 'ax/models/torch/alebo.py'
adding 'ax/models/torch/botorch.py'
adding 'ax/models/torch/botorch_defaults.py'
adding 'ax/models/torch/botorch_kg.py'
adding 'ax/models/torch/botorch_mes.py'
adding 'ax/models/torch/botorch_moo.py'
adding 'ax/models/torch/botorch_moo_defaults.py'
adding 'ax/models/torch/cbo_lcea.py'
adding 'ax/models/torch/cbo_lcem.py'
adding 'ax/models/torch/cbo_sac.py'
adding 'ax/models/torch/frontier_utils.py'
adding 'ax/models/torch/fully_bayesian.py'
adding 'ax/models/torch/fully_bayesian_model_utils.py'
adding 'ax/models/torch/posterior_mean.py'
adding 'ax/models/torch/randomforest.py'
adding 'ax/models/torch/rembo.py'
adding 'ax/models/torch/utils.py'
adding 'ax/models/torch/botorch_modular/__init__.py'
adding 'ax/models/torch/botorch_modular/acquisition.py'
adding 'ax/models/torch/botorch_modular/kernels.py'
adding 'ax/models/torch/botorch_modular/list_surrogate.py'
adding 'ax/models/torch/botorch_modular/model.py'
adding 'ax/models/torch/botorch_modular/multi_fidelity.py'
adding 'ax/models/torch/botorch_modular/optimizer_argparse.py'
adding 'ax/models/torch/botorch_modular/sebo.py'
adding 'ax/models/torch/botorch_modular/surrogate.py'
adding 'ax/models/torch/botorch_modular/utils.py'
adding 'ax/models/torch/botorch_modular/input_constructors/__init__.py'
adding 'ax/models/torch/botorch_modular/input_constructors/covar_modules.py'
adding 'ax/models/torch/botorch_modular/input_constructors/input_transforms.py'
adding 'ax/models/torch/botorch_modular/input_constructors/outcome_transform.py'
adding 'ax/models/torch/tests/__init__.py'
adding 'ax/models/torch/tests/test_acquisition.py'
adding 'ax/models/torch/tests/test_covar_modules_argparse.py'
adding 'ax/models/torch/tests/test_input_transform_argparse.py'
adding 'ax/models/torch/tests/test_kernels.py'
adding 'ax/models/torch/tests/test_model.py'
adding 'ax/models/torch/tests/test_multi_fidelity.py'
adding 'ax/models/torch/tests/test_optimizer_argparse.py'
adding 'ax/models/torch/tests/test_outcome_transform_argparse.py'
adding 'ax/models/torch/tests/test_sebo.py'
adding 'ax/models/torch/tests/test_surrogate.py'
adding 'ax/models/torch/tests/test_utils.py'
adding 'ax/plot/__init__.py'
adding 'ax/plot/bandit_rollout.py'
adding 'ax/plot/base.py'
adding 'ax/plot/color.py'
adding 'ax/plot/contour.py'
adding 'ax/plot/diagnostic.py'
adding 'ax/plot/feature_importances.py'
adding 'ax/plot/helper.py'
adding 'ax/plot/marginal_effects.py'
adding 'ax/plot/parallel_coordinates.py'
adding 'ax/plot/pareto_frontier.py'
adding 'ax/plot/pareto_utils.py'
adding 'ax/plot/render.py'
adding 'ax/plot/scatter.py'
adding 'ax/plot/slice.py'
adding 'ax/plot/table_view.py'
adding 'ax/plot/trace.py'
adding 'ax/plot/css/__init__.py'
adding 'ax/plot/css/base.css'
adding 'ax/plot/js/__init__.py'
adding 'ax/plot/js/generic_plotly.js'
adding 'ax/plot/js/common/__init__.py'
adding 'ax/plot/js/common/css.js'
adding 'ax/plot/js/common/helpers.js'
adding 'ax/plot/js/common/plotly_offline.js'
adding 'ax/plot/js/common/plotly_online.js'
adding 'ax/plot/js/common/plotly_requires.js'
adding 'ax/plot/tests/__init__.py'
adding 'ax/plot/tests/test_contours.py'
adding 'ax/plot/tests/test_diagnostic.py'
adding 'ax/plot/tests/test_feature_importances.py'
adding 'ax/plot/tests/test_fitted_scatter.py'
adding 'ax/plot/tests/test_helper.py'
adding 'ax/plot/tests/test_parallel_coordinates.py'
adding 'ax/plot/tests/test_pareto_utils.py'
adding 'ax/plot/tests/test_slices.py'
adding 'ax/plot/tests/test_tile_fitted.py'
adding 'ax/plot/tests/test_traces.py'
adding 'ax/runners/__init__.py'
adding 'ax/runners/simulated_backend.py'
adding 'ax/runners/single_running_trial_mixin.py'
adding 'ax/runners/synthetic.py'
adding 'ax/runners/torchx.py'
adding 'ax/runners/tests/__init__.py'
adding 'ax/runners/tests/test_single_running_trial_mixin.py'
adding 'ax/runners/tests/test_torchx.py'
adding 'ax/service/__init__.py'
adding 'ax/service/ax_client.py'
adding 'ax/service/interactive_loop.py'
adding 'ax/service/managed_loop.py'
adding 'ax/service/scheduler.py'
adding 'ax/service/tests/__init__.py'
adding 'ax/service/tests/scheduler_test_utils.py'
adding 'ax/service/tests/test_ax_client.py'
adding 'ax/service/tests/test_best_point.py'
adding 'ax/service/tests/test_best_point_utils.py'
adding 'ax/service/tests/test_early_stopping.py'
adding 'ax/service/tests/test_global_stopping.py'
adding 'ax/service/tests/test_instantiation_utils.py'
adding 'ax/service/tests/test_interactive_loop.py'
adding 'ax/service/tests/test_managed_loop.py'
adding 'ax/service/tests/test_report_utils.py'
adding 'ax/service/tests/test_scheduler.py'
adding 'ax/service/tests/test_with_db_settings_base.py'
adding 'ax/service/utils/__init__.py'
adding 'ax/service/utils/best_point.py'
adding 'ax/service/utils/best_point_mixin.py'
adding 'ax/service/utils/early_stopping.py'
adding 'ax/service/utils/instantiation.py'
adding 'ax/service/utils/report_utils.py'
adding 'ax/service/utils/scheduler_options.py'
adding 'ax/service/utils/with_db_settings_base.py'
adding 'ax/storage/__init__.py'
adding 'ax/storage/botorch_modular_registry.py'
adding 'ax/storage/metric_registry.py'
adding 'ax/storage/registry_bundle.py'
adding 'ax/storage/runner_registry.py'
adding 'ax/storage/transform_registry.py'
adding 'ax/storage/utils.py'
adding 'ax/storage/json_store/__init__.py'
adding 'ax/storage/json_store/decoder.py'
adding 'ax/storage/json_store/decoders.py'
adding 'ax/storage/json_store/encoder.py'
adding 'ax/storage/json_store/encoders.py'
adding 'ax/storage/json_store/load.py'
adding 'ax/storage/json_store/registry.py'
adding 'ax/storage/json_store/save.py'
adding 'ax/storage/json_store/tests/__init__.py'
adding 'ax/storage/json_store/tests/test_json_store.py'
adding 'ax/storage/sqa_store/__init__.py'
adding 'ax/storage/sqa_store/db.py'
adding 'ax/storage/sqa_store/decoder.py'
adding 'ax/storage/sqa_store/delete.py'
adding 'ax/storage/sqa_store/encoder.py'
adding 'ax/storage/sqa_store/json.py'
adding 'ax/storage/sqa_store/load.py'
adding 'ax/storage/sqa_store/reduced_state.py'
adding 'ax/storage/sqa_store/save.py'
adding 'ax/storage/sqa_store/sqa_classes.py'
adding 'ax/storage/sqa_store/sqa_config.py'
adding 'ax/storage/sqa_store/sqa_enum.py'
adding 'ax/storage/sqa_store/structs.py'
adding 'ax/storage/sqa_store/timestamp.py'
adding 'ax/storage/sqa_store/utils.py'
adding 'ax/storage/sqa_store/validation.py'
adding 'ax/storage/sqa_store/tests/__init__.py'
adding 'ax/storage/sqa_store/tests/test_sqa_store.py'
adding 'ax/storage/sqa_store/tests/test_utils.py'
adding 'ax/storage/sqa_store/tests/utils.py'
adding 'ax/utils/__init__.py'
adding 'ax/utils/common/__init__.py'
adding 'ax/utils/common/base.py'
adding 'ax/utils/common/constants.py'
adding 'ax/utils/common/decorator.py'
adding 'ax/utils/common/docutils.py'
adding 'ax/utils/common/equality.py'
adding 'ax/utils/common/executils.py'
adding 'ax/utils/common/kwargs.py'
adding 'ax/utils/common/logger.py'
adding 'ax/utils/common/mock.py'
adding 'ax/utils/common/random.py'
adding 'ax/utils/common/result.py'
adding 'ax/utils/common/serialization.py'
adding 'ax/utils/common/testutils.py'
adding 'ax/utils/common/timeutils.py'
adding 'ax/utils/common/typeutils.py'
adding 'ax/utils/common/typeutils_nonnative.py'
adding 'ax/utils/common/typeutils_torch.py'
adding 'ax/utils/common/tests/__init__.py'
adding 'ax/utils/common/tests/test_docutils.py'
adding 'ax/utils/common/tests/test_equality.py'
adding 'ax/utils/common/tests/test_executils.py'
adding 'ax/utils/common/tests/test_kwargutils.py'
adding 'ax/utils/common/tests/test_logger.py'
adding 'ax/utils/common/tests/test_random.py'
adding 'ax/utils/common/tests/test_result.py'
adding 'ax/utils/common/tests/test_serialization.py'
adding 'ax/utils/common/tests/test_testutils.py'
adding 'ax/utils/common/tests/test_typeutils.py'
adding 'ax/utils/flake8_plugins/__init__.py'
adding 'ax/utils/flake8_plugins/docstring_checker.py'
adding 'ax/utils/measurement/__init__.py'
adding 'ax/utils/measurement/synthetic_functions.py'
adding 'ax/utils/measurement/tests/__init__.py'
adding 'ax/utils/measurement/tests/test_synthetic_functions.py'
adding 'ax/utils/notebook/__init__.py'
adding 'ax/utils/notebook/plotting.py'
adding 'ax/utils/report/__init__.py'
adding 'ax/utils/report/render.py'
adding 'ax/utils/report/resources/__init__.py'
adding 'ax/utils/report/resources/base_template.html'
adding 'ax/utils/report/resources/report.css'
adding 'ax/utils/report/resources/simple_template.html'
adding 'ax/utils/report/resources/sufficient_statistic.html'
adding 'ax/utils/report/tests/__init__.py'
adding 'ax/utils/report/tests/test_render.py'
adding 'ax/utils/sensitivity/__init__.py'
adding 'ax/utils/sensitivity/derivative_gp.py'
adding 'ax/utils/sensitivity/derivative_measures.py'
adding 'ax/utils/sensitivity/sobol_measures.py'
adding 'ax/utils/sensitivity/tests/__init__.py'
adding 'ax/utils/sensitivity/tests/test_sensitivity.py'
adding 'ax/utils/stats/__init__.py'
adding 'ax/utils/stats/model_fit_stats.py'
adding 'ax/utils/stats/statstools.py'
adding 'ax/utils/stats/tests/__init__.py'
adding 'ax/utils/stats/tests/test_model_fit_stats.py'
adding 'ax/utils/stats/tests/test_statstools.py'
adding 'ax/utils/testing/__init__.py'
adding 'ax/utils/testing/backend_scheduler.py'
adding 'ax/utils/testing/backend_simulator.py'
adding 'ax/utils/testing/benchmark_stubs.py'
adding 'ax/utils/testing/core_stubs.py'
adding 'ax/utils/testing/manifest.py'
adding 'ax/utils/testing/mock.py'
adding 'ax/utils/testing/modeling_stubs.py'
adding 'ax/utils/testing/test_init_files.py'
adding 'ax/utils/testing/torch_stubs.py'
adding 'ax/utils/testing/utils.py'
adding 'ax/utils/testing/metrics/__init__.py'
adding 'ax/utils/testing/metrics/backend_simulator_map.py'
adding 'ax/utils/testing/metrics/branin_backend_map.py'
adding 'ax/utils/testing/tests/__init__.py'
adding 'ax/utils/testing/tests/test_backend_simulator.py'
adding 'ax/utils/testing/tests/test_utils.py'
adding 'ax/utils/tutorials/__init__.py'
adding 'ax/utils/tutorials/cnn_utils.py'
adding 'ax_platform-0.4.0.dist-info/LICENSE'
adding 'ax_platform-0.4.0.dist-info/METADATA'
adding 'ax_platform-0.4.0.dist-info/WHEEL'
adding 'ax_platform-0.4.0.dist-info/top_level.txt'
adding 'ax_platform-0.4.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built ax_platform-0.4.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ax_platform-0.4.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed ax_platform-0.4.0-py3-none-any.whl
Finished executing pypaInstallPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/i601k7nzl79732hc3yjrq7l1fafzxy86-python3.12-ax-0.4.0
checking for references to /build/ in /nix/store/i601k7nzl79732hc3yjrq7l1fafzxy86-python3.12-ax-0.4.0...
patching script interpreter paths in /nix/store/i601k7nzl79732hc3yjrq7l1fafzxy86-python3.12-ax-0.4.0
stripping (with command strip and flags -S -p) in  /nix/store/i601k7nzl79732hc3yjrq7l1fafzxy86-python3.12-ax-0.4.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/d3s4qkrjsp6ypdnfa4sl08vvnla7c8dg-python3.12-ax-0.4.0-dist
checking for references to /build/ in /nix/store/d3s4qkrjsp6ypdnfa4sl08vvnla7c8dg-python3.12-ax-0.4.0-dist...
patching script interpreter paths in /nix/store/d3s4qkrjsp6ypdnfa4sl08vvnla7c8dg-python3.12-ax-0.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: ax
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.12.3, pytest-8.1.1, pluggy-1.4.0
rootdir: /build/source
configfile: pytest.ini
plugins: hypothesis-6.100.1, pyfakefs-5.4.1, jaxtyping-0.2.28, typeguard-4.2.1
collecting ... 
collecting 0 items                                                             
collecting 515 items                                                           
collecting 634 items                                                           
collecting 1115 items                                                          
collected 1115 items / 6 deselected / 1109 selected                            

ax/analysis/helpers/tests/test_cross_validation_helpers.py FFFF          [  0%]
ax/analysis/helpers/tests/test_cv_consistency_checks.py FF.              [  0%]
ax/analysis/tests/test_cross_validation_plot.py ..                       [  0%]
ax/analysis/tests/test_parallel_coordinates_plot.py .....                [  1%]
ax/analysis/tests/test_predicted_outcomes_dot_plot.py ..                 [  1%]
ax/core/tests/test_arm.py ......                                         [  1%]
ax/core/tests/test_batch_trial.py ............................           [  4%]
ax/core/tests/test_data.py ................                              [  5%]
ax/core/tests/test_experiment.py ....................................... [  9%]
                                                                         [  9%]
ax/core/tests/test_formatting_utils.py .........                         [ 10%]
ax/core/tests/test_generation_strategy_interface.py ...                  [ 10%]
ax/core/tests/test_generator_run.py ..........                           [ 11%]
ax/core/tests/test_map_data.py .......                                   [ 12%]
ax/core/tests/test_map_metric.py .....                                   [ 12%]
ax/core/tests/test_metric.py .........                                   [ 13%]
ax/core/tests/test_multi_type_experiment.py ....                         [ 13%]
ax/core/tests/test_objective.py ....                                     [ 14%]
ax/core/tests/test_observation.py ................                       [ 15%]
ax/core/tests/test_optimization_config.py ..........                     [ 16%]
ax/core/tests/test_outcome_constraint.py ..............                  [ 17%]
ax/core/tests/test_parameter.py ........................................ [ 21%]
....                                                                     [ 21%]
ax/core/tests/test_parameter_constraint.py ...................           [ 23%]
ax/core/tests/test_parameter_distribution.py .                           [ 23%]
ax/core/tests/test_risk_measures.py .                                    [ 23%]
ax/core/tests/test_runner.py ........                                    [ 24%]
ax/core/tests/test_search_space.py ..............................        [ 26%]
ax/core/tests/test_trial.py ...................                          [ 28%]
ax/core/tests/test_types.py ...                                          [ 28%]
ax/global_stopping/tests/test_strategies.py ......                       [ 29%]
ax/health_check/tests/test_search_space.py .                             [ 29%]
ax/metrics/tests/test_chemistry.py .                                     [ 29%]
ax/metrics/tests/test_curve.py .                                         [ 29%]
ax/metrics/tests/test_dict_lookup.py .                                   [ 29%]
ax/metrics/tests/test_noisy_function.py .                                [ 29%]
ax/metrics/tests/test_sklearn.py .                                       [ 30%]
ax/metrics/tests/test_tensorboard.py ....                                [ 30%]
ax/modelbridge/tests/test_aepsych_criterion.py ..                        [ 30%]
ax/modelbridge/tests/test_alebo_strategy.py ..                           [ 30%]
ax/modelbridge/tests/test_base_modelbridge.py ...............            [ 32%]
ax/modelbridge/tests/test_cross_validation.py ..........                 [ 33%]
ax/modelbridge/tests/test_discrete_modelbridge.py .....                  [ 33%]
ax/modelbridge/tests/test_dispatch_utils.py ...................          [ 35%]
ax/modelbridge/tests/test_external_generation_node.py ..                 [ 35%]
ax/modelbridge/tests/test_factory.py ................                    [ 36%]
ax/modelbridge/tests/test_generation_node.py ............                [ 37%]
ax/modelbridge/tests/test_generation_strategy.py ....................... [ 39%]
..........                                                               [ 40%]
ax/modelbridge/tests/test_hierarchical_search_space.py ...               [ 41%]
ax/modelbridge/tests/test_map_torch_modelbridge.py .                     [ 41%]
ax/modelbridge/tests/test_model_fit_metrics.py .                         [ 41%]
ax/modelbridge/tests/test_model_spec.py ........                         [ 42%]
ax/modelbridge/tests/test_modelbridge_utils.py ......                    [ 42%]
ax/modelbridge/tests/test_pairwise_modelbridge.py .                      [ 42%]
ax/modelbridge/tests/test_prediction_utils.py ...                        [ 42%]
ax/modelbridge/tests/test_random_modelbridge.py .....                    [ 43%]
ax/modelbridge/tests/test_registry.py .................                  [ 44%]
ax/modelbridge/tests/test_rembo_strategy.py ..                           [ 45%]
ax/modelbridge/tests/test_robust_modelbridge.py ....                     [ 45%]
ax/modelbridge/tests/test_torch_modelbridge.py ..........                [ 46%]
ax/modelbridge/tests/test_torch_moo_modelbridge.py .......               [ 46%]
ax/modelbridge/tests/test_transform_utils.py ..                          [ 47%]
ax/modelbridge/tests/test_transition_criterion.py ......                 [ 47%]
ax/modelbridge/tests/test_utils.py .....                                 [ 48%]
ax/modelbridge/transforms/tests/test_base_transform.py ..                [ 48%]
ax/modelbridge/transforms/tests/test_cap_parameter_transform.py ..       [ 48%]
ax/modelbridge/transforms/tests/test_cast_transform.py ........          [ 49%]
ax/modelbridge/transforms/tests/test_centered_unit_x_transform.py ...... [ 49%]
....                                                                     [ 50%]
ax/modelbridge/transforms/tests/test_choice_encode_transform.py ........ [ 50%]
...                                                                      [ 51%]
ax/modelbridge/transforms/tests/test_convert_metric_names_transform.py . [ 51%]
..                                                                       [ 51%]
ax/modelbridge/transforms/tests/test_deprecated_transform_mixin.py ...   [ 51%]
ax/modelbridge/transforms/tests/test_derelativize_transform.py ..        [ 51%]
ax/modelbridge/transforms/tests/test_int_range_to_choice_transform.py .. [ 52%]
...                                                                      [ 52%]
ax/modelbridge/transforms/tests/test_int_to_float_transform.py .......   [ 52%]
ax/modelbridge/transforms/tests/test_inverse_gaussian_cdf_y_transform.py . [ 53%]
                                                                         [ 53%]
ax/modelbridge/transforms/tests/test_ivw_transform.py ....               [ 53%]
ax/modelbridge/transforms/tests/test_log_transform.py ....               [ 53%]
ax/modelbridge/transforms/tests/test_log_y_transform.py ......           [ 54%]
ax/modelbridge/transforms/tests/test_logit_transform.py .....            [ 54%]
ax/modelbridge/transforms/tests/test_map_unit_x_transform.py ...         [ 55%]
ax/modelbridge/transforms/tests/test_merge_repeated_measurements_transform.py . [ 55%]
                                                                         [ 55%]
ax/modelbridge/transforms/tests/test_metrics_as_task_transform.py ....   [ 55%]
ax/modelbridge/transforms/tests/test_one_hot_transform.py ......         [ 55%]
ax/modelbridge/transforms/tests/test_percentile_y_transform.py ...       [ 56%]
ax/modelbridge/transforms/tests/test_power_y_transform.py .........      [ 57%]
ax/modelbridge/transforms/tests/test_relativize_transform.py ..........  [ 57%]
ax/modelbridge/transforms/tests/test_remove_fixed_transform.py ....      [ 58%]
ax/modelbridge/transforms/tests/test_rounding_transform.py .             [ 58%]
ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py . [ 58%]
...                                                                      [ 58%]
ax/modelbridge/transforms/tests/test_search_space_to_float_transform.py . [ 58%]
.                                                                        [ 58%]
ax/modelbridge/transforms/tests/test_standardize_y_transform.py ...      [ 59%]
ax/modelbridge/transforms/tests/test_stratified_standardize_y_transform.py . [ 59%]
...                                                                      [ 59%]
ax/modelbridge/transforms/tests/test_task_encode_transform.py ....       [ 59%]
ax/modelbridge/transforms/tests/test_trial_as_task_transform.py ....     [ 60%]
ax/modelbridge/transforms/tests/test_unit_x_transform.py .....           [ 60%]
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py ..... [ 61%]
..                                                                       [ 61%]
ax/modelbridge/transforms/tests/test_winsorize_transform.py ............ [ 62%]
.                                                                        [ 62%]
ax/models/tests/test_alebo.py ....                                       [ 62%]
ax/models/tests/test_alebo_initializer.py .                              [ 63%]
ax/models/tests/test_base.py .                                           [ 63%]
ax/models/tests/test_botorch_defaults.py ......                          [ 63%]
ax/models/tests/test_botorch_kg.py ...                                   [ 63%]
ax/models/tests/test_botorch_mes.py ...                                  [ 64%]
ax/models/tests/test_botorch_model.py ..........                         [ 65%]
ax/models/tests/test_botorch_moo_defaults.py ..........                  [ 66%]
ax/models/tests/test_botorch_moo_model.py ..........                     [ 66%]
ax/models/tests/test_cbo_lcea.py .                                       [ 66%]
ax/models/tests/test_cbo_lcem.py .                                       [ 67%]
ax/models/tests/test_cbo_sac.py .                                        [ 67%]
ax/models/tests/test_discrete.py ......                                  [ 67%]
ax/models/tests/test_eb_thompson.py .....                                [ 68%]
ax/models/tests/test_full_factorial.py ...                               [ 68%]
ax/models/tests/test_fully_bayesian.py ..........................        [ 70%]
ax/models/tests/test_model_utils.py ....                                 [ 71%]
ax/models/tests/test_posterior_mean.py .                                 [ 71%]
ax/models/tests/test_random.py .......                                   [ 71%]
ax/models/tests/test_randomforest.py .                                   [ 71%]
ax/models/tests/test_rembo.py .                                          [ 72%]
ax/models/tests/test_rembo_initializer.py .                              [ 72%]
ax/models/tests/test_sobol.py ............                               [ 73%]
ax/models/tests/test_thompson.py ........                                [ 73%]
ax/models/tests/test_torch.py .....                                      [ 74%]
ax/models/tests/test_torch_model_utils.py ..............                 [ 75%]
ax/models/tests/test_torch_utils.py ...                                  [ 75%]
ax/models/tests/test_uniform.py .......                                  [ 76%]
ax/models/torch/tests/test_acquisition.py ..........                     [ 77%]
ax/models/torch/tests/test_covar_modules_argparse.py .....               [ 77%]
ax/models/torch/tests/test_input_transform_argparse.py .......           [ 78%]
ax/models/torch/tests/test_kernels.py ..                                 [ 78%]
ax/models/torch/tests/test_model.py ......................               [ 80%]
ax/models/torch/tests/test_multi_fidelity.py .                           [ 80%]
ax/models/torch/tests/test_optimizer_argparse.py .......                 [ 81%]
ax/models/torch/tests/test_outcome_transform_argparse.py ....            [ 81%]
ax/models/torch/tests/test_sebo.py ...                                   [ 82%]
ax/models/torch/tests/test_surrogate.py .........................        [ 84%]
ax/models/torch/tests/test_utils.py ..............                       [ 85%]
ax/plot/tests/long_running/test_pareto_utils.py ..                       [ 85%]
ax/plot/tests/test_contours.py .                                         [ 85%]
ax/plot/tests/test_diagnostic.py .                                       [ 85%]
ax/plot/tests/test_feature_importances.py .                              [ 86%]
ax/plot/tests/test_fitted_scatter.py .                                   [ 86%]
ax/plot/tests/test_helper.py ..                                          [ 86%]
ax/plot/tests/test_parallel_coordinates.py .                             [ 86%]
ax/plot/tests/test_pareto_utils.py .......                               [ 87%]
ax/plot/tests/test_slices.py .                                           [ 87%]
ax/plot/tests/test_tile_fitted.py ..                                     [ 87%]
ax/plot/tests/test_traces.py ...                                         [ 87%]
ax/runners/tests/test_single_running_trial_mixin.py ...                  [ 87%]
ax/service/tests/test_best_point.py ....                                 [ 88%]
ax/service/tests/test_best_point_utils.py .........                      [ 88%]
ax/service/tests/test_early_stopping.py ..                               [ 89%]
ax/service/tests/test_global_stopping.py ..                              [ 89%]
ax/service/tests/test_instantiation_utils.py .........                   [ 90%]
ax/service/tests/test_interactive_loop.py ..                             [ 90%]
ax/service/tests/test_managed_loop.py ................                   [ 91%]
ax/service/tests/test_report_utils.py ....................               [ 93%]
ax/utils/common/tests/test_docutils.py ...                               [ 93%]
ax/utils/common/tests/test_equality.py .....                             [ 94%]
ax/utils/common/tests/test_executils.py ..........                       [ 95%]
ax/utils/common/tests/test_kwargutils.py ..                              [ 95%]
ax/utils/common/tests/test_logger.py ....                                [ 95%]
ax/utils/common/tests/test_random.py ...                                 [ 96%]
ax/utils/common/tests/test_result.py .....                               [ 96%]
ax/utils/common/tests/test_serialization.py .                            [ 96%]
ax/utils/common/tests/test_testutils.py .....                            [ 97%]
ax/utils/common/tests/test_typeutils.py .......                          [ 97%]
ax/utils/measurement/tests/test_synthetic_functions.py .....             [ 98%]
ax/utils/report/tests/test_render.py .                                   [ 98%]
ax/utils/sensitivity/tests/test_sensitivity.py ......                    [ 98%]
ax/utils/stats/tests/test_model_fit_stats.py ..                          [ 98%]
ax/utils/stats/tests/test_statstools.py ........                         [ 99%]
ax/utils/testing/test_init_files.py .                                    [ 99%]
ax/utils/testing/tests/test_backend_simulator.py ..                      [ 99%]
ax/utils/testing/tests/test_utils.py .                                   [100%]

=================================== FAILURES ===================================
___________ TestCrossValidationHelpers.test_get_min_max_with_errors ____________

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe574f5e80>
name = '__class__'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
            raise AttributeError(name)
>       elif self._mock_methods is not None:

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:656: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe574f5e80>
name = '_mock_methods'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
>           raise AttributeError(name)
E           AttributeError: _mock_methods

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:655: AttributeError

The above exception was the direct cause of the following exception:
ax/utils/testing/mock.py:132: in inner
    with fast_botorch_optimize_context_manager():
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
ax/utils/testing/mock.py:64: in fast_botorch_optimize_context_manager
    mock_generation = es.enter_context(
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:526: in enter_context
    result = _enter(cm)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1512: in __enter__
    new = Klass(**_kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe574f5e80>
args = ()
kw = {'name': 'minimize_with_timeout', 'wraps': <function fast_botorch_optimize_context_manager.<locals>.one_iteration_minimize at 0x7ffe56094d60>}

>   def __init__(self, /, *args, **kw):
E   SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a result with an exception set

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:2119: SystemError
__________ TestCrossValidationHelpers.test_obs_vs_pred_dropdown_plot ___________

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607d550>
name = '__class__'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
            raise AttributeError(name)
>       elif self._mock_methods is not None:

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:656: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607d550>
name = '_mock_methods'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
>           raise AttributeError(name)
E           AttributeError: _mock_methods

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:655: AttributeError

The above exception was the direct cause of the following exception:
ax/utils/testing/mock.py:132: in inner
    with fast_botorch_optimize_context_manager():
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
ax/utils/testing/mock.py:64: in fast_botorch_optimize_context_manager
    mock_generation = es.enter_context(
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:526: in enter_context
    result = _enter(cm)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1512: in __enter__
    new = Klass(**_kwargs)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:2120: in __init__
    self._mock_set_magics()  # make magic work for kwargs in init
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607d550>

>   def _mock_set_magics(self):
E   SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a result with an exception set

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:2125: SystemError
_______________ TestCrossValidationHelpers.test_store_df_to_file _______________

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607ef30>
name = '__class__'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
            raise AttributeError(name)
>       elif self._mock_methods is not None:

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:656: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607ef30>
name = '_mock_methods'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
>           raise AttributeError(name)
E           AttributeError: _mock_methods

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:655: AttributeError

The above exception was the direct cause of the following exception:
ax/utils/testing/mock.py:132: in inner
    with fast_botorch_optimize_context_manager():
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
ax/utils/testing/mock.py:64: in fast_botorch_optimize_context_manager
    mock_generation = es.enter_context(
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:526: in enter_context
    result = _enter(cm)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1512: in __enter__
    new = Klass(**_kwargs)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:2120: in __init__
    self._mock_set_magics()  # make magic work for kwargs in init
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:2129: in _mock_set_magics
    if getattr(self, "_mock_methods", None) is not None:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607ef30>
name = '_mock_methods'

>   def __getattr__(self, name):
E   SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a result with an exception set

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:653: SystemError
______________ TestCrossValidationHelpers.test_store_plot_as_dict ______________

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607f4a0>
name = '__class__'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
            raise AttributeError(name)
>       elif self._mock_methods is not None:

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:656: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607f4a0>
name = '_mock_methods'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
>           raise AttributeError(name)
E           AttributeError: _mock_methods

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:655: AttributeError

The above exception was the direct cause of the following exception:
ax/utils/testing/mock.py:132: in inner
    with fast_botorch_optimize_context_manager():
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
ax/utils/testing/mock.py:64: in fast_botorch_optimize_context_manager
    mock_generation = es.enter_context(
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:526: in enter_context
    result = _enter(cm)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1512: in __enter__
    new = Klass(**_kwargs)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:2121: in __init__
    _safe_super(MagicMixin, self).__init__(*args, **kw)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607f4a0>
spec = None, side_effect = None, return_value = sentinel.DEFAULT
wraps = <function fast_botorch_optimize_context_manager.<locals>.one_iteration_minimize at 0x7ffe55eed300>
name = 'minimize_with_timeout', spec_set = None, parent = None
_spec_state = None, _new_name = '', _new_parent = None, kwargs = {}

>   def __init__(self, spec=None, side_effect=None, return_value=DEFAULT,
                 wraps=None, name=None, spec_set=None, parent=None,
                 _spec_state=None, _new_name='', _new_parent=None, **kwargs):
E                SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a result with an exception set

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1112: SystemError
____________ TestCVConsistencyCheck.test_error_scatter_data_branin _____________

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe55f05c10>
name = '__class__'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
            raise AttributeError(name)
>       elif self._mock_methods is not None:

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:656: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe55f05c10>
name = '_mock_methods'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
>           raise AttributeError(name)
E           AttributeError: _mock_methods

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:655: AttributeError

The above exception was the direct cause of the following exception:
ax/utils/testing/mock.py:132: in inner
    with fast_botorch_optimize_context_manager():
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
ax/utils/testing/mock.py:64: in fast_botorch_optimize_context_manager
    mock_generation = es.enter_context(
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:526: in enter_context
    result = _enter(cm)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1512: in __enter__
    new = Klass(**_kwargs)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:2121: in __init__
    _safe_super(MagicMixin, self).__init__(*args, **kw)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1116: in __init__
    _safe_super(CallableMixin, self).__init__(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe55f05c10>
spec = None
wraps = <function fast_botorch_optimize_context_manager.<locals>.one_iteration_minimize at 0x7ffe55eed620>
name = 'minimize_with_timeout', spec_set = None, parent = None
_spec_state = None, _new_name = '', _new_parent = None
_spec_as_instance = False, _eat_self = None, unsafe = False, kwargs = {}

>   def __init__(
            self, spec=None, wraps=None, name=None, spec_set=None,
            parent=None, _spec_state=None, _new_name='', _new_parent=None,
            _spec_as_instance=False, _eat_self=None, unsafe=False, **kwargs
        ):
E       SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a result with an exception set

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:439: SystemError
____________ TestCVConsistencyCheck.test_error_scatter_trace_branin ____________

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607ede0>
name = '__class__'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
            raise AttributeError(name)
>       elif self._mock_methods is not None:

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:656: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607ede0>
name = '_mock_methods'

    def __getattr__(self, name):
        if name in {'_mock_methods', '_mock_unsafe'}:
>           raise AttributeError(name)
E           AttributeError: _mock_methods

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:655: AttributeError

The above exception was the direct cause of the following exception:
ax/utils/testing/mock.py:132: in inner
    with fast_botorch_optimize_context_manager():
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
ax/utils/testing/mock.py:64: in fast_botorch_optimize_context_manager
    mock_generation = es.enter_context(
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/contextlib.py:526: in enter_context
    result = _enter(cm)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1512: in __enter__
    new = Klass(**_kwargs)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:2121: in __init__
    _safe_super(MagicMixin, self).__init__(*args, **kw)
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:1116: in __init__
    _safe_super(CallableMixin, self).__init__(
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:460: in __init__
    self._mock_add_spec(spec, spec_set, _spec_as_instance, _eat_self)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError('_mock_methods') raised in repr()] MagicMock object at 0x7ffe5607ede0>
spec = None, spec_set = None, _spec_as_instance = False, _eat_self = False

>   def _mock_add_spec(self, spec, spec_set, _spec_as_instance=False,
                       _eat_self=False):
E                      SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a result with an exception set

/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/mock.py:508: SystemError
=============================== warnings summary ===============================
<frozen importlib._bootstrap>:488
  <frozen importlib._bootstrap>:488: DeprecationWarning:
  
  Type google.protobuf.pyext._message.ScalarMapContainer uses PyType_Spec with a metaclass that has custom tp_new. This is deprecated and will no longer be allowed in Python 3.14.

<frozen importlib._bootstrap>:488
  <frozen importlib._bootstrap>:488: DeprecationWarning:
  
  Type google.protobuf.pyext._message.MessageMapContainer uses PyType_Spec with a metaclass that has custom tp_new. This is deprecated and will no longer be allowed in Python 3.14.

../../nix/store/xil4dr9mz5xgsb8phq0qxfdrrvnw5jrz-python3.12-protobuf-4.24.4/lib/python3.12/site-packages/google/protobuf/internal/well_known_types.py:93
  /nix/store/xil4dr9mz5xgsb8phq0qxfdrrvnw5jrz-python3.12-protobuf-4.24.4/lib/python3.12/site-packages/google/protobuf/internal/well_known_types.py:93: DeprecationWarning:
  
  datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).

ax/analysis/helpers/tests/test_cv_consistency_checks.py::TestCVConsistencyCheck::test_obs_vs_pred_dropdown_plot_branin
ax/analysis/helpers/tests/test_cv_consistency_checks.py::TestCVConsistencyCheck::test_obs_vs_pred_dropdown_plot_branin
ax/analysis/tests/test_cross_validation_plot.py::TestCrossValidationPlot::test_cross_validation_plot
ax/analysis/tests/test_cross_validation_plot.py::TestCrossValidationPlot::test_cross_validation_plot
  /build/source/ax/analysis/cross_validation_plot.py:178: DeprecationWarning:
  
  the `interpolation=` argument to nanpercentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/core/tests/test_batch_trial.py: 28 warnings
ax/core/tests/test_metric.py: 1 warning
  /build/source/ax/utils/testing/core_stubs.py:1351: AxParameterWarning:
  
  `is_ordered` is not specified for `ChoiceParameter` "y". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `is_ordered` during `ChoiceParameter` construction.

ax/core/tests/test_batch_trial.py: 28 warnings
ax/core/tests/test_metric.py: 1 warning
  /build/source/ax/utils/testing/core_stubs.py:1351: AxParameterWarning:
  
  `sort_values` is not specified for `ChoiceParameter` "y". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `sort_values` during `ChoiceParameter` construction.

ax/core/tests/test_batch_trial.py::BatchTrialTest::test_StatusQuo
  /nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/case.py:589: DeprecationWarning:
  
  clone() method is getting deprecated. Please use clone_to() instead.

ax/core/tests/test_data.py::DataTest::test_Data
  /build/source/ax/core/tests/test_data.py:93: UserWarning:
  
  Boolean Series key will be reindexed to match DataFrame index.

ax/core/tests/test_data.py::DataTest::test_Data
  /build/source/ax/core/tests/test_data.py:93: FutureWarning:
  
  Calling float on a single element Series is deprecated and will raise a TypeError in the future. Use float(ser.iloc[0]) instead

ax/core/tests/test_data.py::DataTest::test_Data
  /build/source/ax/core/tests/test_data.py:96: UserWarning:
  
  Boolean Series key will be reindexed to match DataFrame index.

ax/core/tests/test_data.py::DataTest::test_Data
  /build/source/ax/core/tests/test_data.py:96: FutureWarning:
  
  Calling float on a single element Series is deprecated and will raise a TypeError in the future. Use float(ser.iloc[0]) instead

ax/core/tests/test_experiment.py: 19 warnings
  /build/source/ax/core/experiment.py:1299: FutureWarning:
  
  A value is trying to be set on a copy of a DataFrame or Series through chained assignment using an inplace method.
  The behavior will change in pandas 3.0. This inplace method will never work because the intermediate object on which we are setting values always behaves as a copy.
  
  For example, when doing 'df[col].method(value, inplace=True)', try using 'df.method({col: value}, inplace=True)' or df[col] = df[col].method(value) instead, to perform the operation inplace on the original object.

ax/core/tests/test_experiment.py: 18 warnings
  /build/source/ax/core/experiment.py:1296: FutureWarning:
  
  A value is trying to be set on a copy of a DataFrame or Series through chained assignment using an inplace method.
  The behavior will change in pandas 3.0. This inplace method will never work because the intermediate object on which we are setting values always behaves as a copy.
  
  For example, when doing 'df[col].method(value, inplace=True)', try using 'df.method({col: value}, inplace=True)' or df[col] = df[col].method(value) instead, to perform the operation inplace on the original object.

ax/core/tests/test_experiment.py: 76 warnings
ax/core/tests/test_map_data.py: 3 warnings
ax/core/tests/test_map_metric.py: 3 warnings
ax/core/tests/test_trial.py: 10 warnings
ax/metrics/tests/test_tensorboard.py: 8 warnings
ax/modelbridge/tests/test_map_torch_modelbridge.py: 17 warnings
ax/service/tests/test_report_utils.py: 95 warnings
  /build/source/ax/core/map_data.py:190: FutureWarning:
  
  The behavior of DataFrame concatenation with empty or all-NA entries is deprecated. In a future version, this will no longer exclude empty or all-NA columns when determining the result dtypes. To retain the old behavior, exclude the relevant entries before the concat operation.

ax/core/tests/test_map_data.py::MapDataTest::test_combine
  /build/source/ax/core/map_data.py:193: FutureWarning:
  
  Downcasting object dtype arrays on .fillna, .ffill, .bfill is deprecated and will change in a future version. Call result.infer_objects(copy=False) instead. To opt-in to the future behavior, set `pd.set_option('future.no_silent_downcasting', True)`

ax/core/tests/test_multi_type_experiment.py::MultiTypeExperimentTest::test_MTExperimentFlow
  /build/source/ax/core/tests/test_multi_type_experiment.py:51: UserWarning:
  
  Boolean Series key will be reindexed to match DataFrame index.

ax/core/tests/test_multi_type_experiment.py::MultiTypeExperimentTest::test_MTExperimentFlow
  /build/source/ax/core/tests/test_multi_type_experiment.py:51: FutureWarning:
  
  Calling float on a single element Series is deprecated and will raise a TypeError in the future. Use float(ser.iloc[0]) instead

ax/core/tests/test_multi_type_experiment.py::MultiTypeExperimentTest::test_MTExperimentFlow
  /build/source/ax/core/tests/test_multi_type_experiment.py:52: UserWarning:
  
  Boolean Series key will be reindexed to match DataFrame index.

ax/core/tests/test_multi_type_experiment.py::MultiTypeExperimentTest::test_MTExperimentFlow
  /build/source/ax/core/tests/test_multi_type_experiment.py:52: FutureWarning:
  
  Calling float on a single element Series is deprecated and will raise a TypeError in the future. Use float(ser.iloc[0]) instead

ax/core/tests/test_multi_type_experiment.py::MultiTypeExperimentTest::test_MTExperimentFlow
  /build/source/ax/core/tests/test_multi_type_experiment.py:63: UserWarning:
  
  Boolean Series key will be reindexed to match DataFrame index.

ax/core/tests/test_multi_type_experiment.py::MultiTypeExperimentTest::test_MTExperimentFlow
  /build/source/ax/core/tests/test_multi_type_experiment.py:63: FutureWarning:
  
  Calling float on a single element Series is deprecated and will raise a TypeError in the future. Use float(ser.iloc[0]) instead

ax/core/tests/test_multi_type_experiment.py::MultiTypeExperimentTest::test_MTExperimentFlow
  /build/source/ax/core/tests/test_multi_type_experiment.py:64: UserWarning:
  
  Boolean Series key will be reindexed to match DataFrame index.

ax/core/tests/test_multi_type_experiment.py::MultiTypeExperimentTest::test_MTExperimentFlow
  /build/source/ax/core/tests/test_multi_type_experiment.py:64: FutureWarning:
  
  Calling float on a single element Series is deprecated and will raise a TypeError in the future. Use float(ser.iloc[0]) instead

ax/core/tests/test_objective.py::ObjectiveTest::test_MultiObjectiveBackwardsCompatibility
  /build/source/ax/core/tests/test_objective.py:96: DeprecationWarning:
  
  Passing `metrics` and `minimize` as input to the `MultiObjective` constructor will soon be deprecated. Instead, pass a list of `objectives`. This will become an error in the future.

ax/core/tests/test_objective.py::ObjectiveTest::test_MultiObjectiveBackwardsCompatibility
  /build/source/ax/core/tests/test_objective.py:101: DeprecationWarning:
  
  Passing `metrics` and `minimize` as input to the `MultiObjective` constructor will soon be deprecated. Instead, pass a list of `objectives`. This will become an error in the future.

ax/core/tests/test_observation.py::ObservationsTest::test_ObservationsFromDataWithDifferentTimesSingleTrial
  /nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/case.py:634: UserWarning:
  
  `end_time is not consistent and being discarded from observation data

ax/core/tests/test_observation.py::ObservationsTest::test_ObservationsFromDataWithDifferentTimesSingleTrial
ax/core/tests/test_observation.py::ObservationsTest::test_ObservationsFromDataWithSomeMissingTimes
  /nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/case.py:634: UserWarning:
  
  `start_time is not consistent and being discarded from observation data

ax/core/tests/test_parameter.py::ChoiceParameterTest::test_duplicate_values
  /nix/store/98hvmrbzc3fxipq61wcybk379l8isdmd-python3.12-gpytorch-1.11/lib/python3.12/site-packages/gpytorch/lazy/__init__.py:69: DeprecationWarning:
  
  GPyTorch will be replacing all LazyTensor functionality with the linear operator package. Replace all references to gpytorch.lazy.*LazyTensor with linear_operator.operators.*LinearOperator.

ax/core/tests/test_search_space.py::HierarchicalSearchSpaceTest::test_flatten_observation_features_full_and_dummy
  /build/source/ax/core/tests/test_search_space.py:1028: AxWarning:
  
  Cannot flatten observation features ObservationFeatures(parameters={'model': 'Linear', 'learning_rate': 0.01, 'l2_reg_weight': 0.0001, 'num_boost_rounds': 12}) as full parameterization is not recorded in metadata and `inject_dummy_values_to_complete_flat_parameterization` is set to False.

ax/core/tests/test_search_space.py::HierarchicalSearchSpaceTest::test_flatten_observation_features_inject_dummy_parameter_values_with_random
  /build/source/ax/core/tests/test_search_space.py:900: AxWarning:
  
  Cannot flatten observation features ObservationFeatures(parameters={'model': 'Linear', 'learning_rate': 0.01, 'l2_reg_weight': 0.0001}) as full parameterization is not recorded in metadata and `inject_dummy_values_to_complete_flat_parameterization` is set to False.

ax/core/tests/test_search_space.py::HierarchicalSearchSpaceTest::test_flatten_observation_features_inject_dummy_parameter_values_with_random
  /build/source/ax/core/tests/test_search_space.py:924: AxWarning:
  
  Cannot flatten observation features ObservationFeatures(parameters={'model': 'XGBoost', 'num_boost_rounds': 12}) as full parameterization is not recorded in metadata and `inject_dummy_values_to_complete_flat_parameterization` is set to False.

ax/modelbridge/tests/test_alebo_strategy.py: 1 warning
ax/modelbridge/tests/test_generation_node.py: 1 warning
ax/modelbridge/tests/test_generation_strategy.py: 3 warnings
ax/modelbridge/tests/test_model_spec.py: 2 warnings
ax/modelbridge/tests/test_rembo_strategy.py: 3 warnings
  /build/source/ax/modelbridge/model_spec.py:319: UserWarning:
  
  Using a factory function to describe the model, so optimization state cannot be stored and optimization is not resumable if interrupted.

ax/modelbridge/tests/test_alebo_strategy.py::ALEBOStrategyTest::test_factory_functions
ax/modelbridge/tests/test_registry.py::ModelRegistryTest::test_ALEBO_Initializer
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
ax/models/tests/test_alebo_initializer.py::ALEBOSobolTest::test_ALEBOSobolModel
ax/models/tests/test_alebo_initializer.py::ALEBOSobolTest::test_ALEBOSobolModel
  /build/source/ax/models/random/alebo_initializer.py:49: DeprecationWarning:
  
  ALEBOInitializer is deprecated.

ax/modelbridge/tests/test_alebo_strategy.py::ALEBOStrategyTest::test_factory_functions
ax/modelbridge/tests/test_registry.py::ModelRegistryTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
  /build/source/ax/models/torch/alebo.py:821: DeprecationWarning:
  
  ALEBO is deprecated and should be removed in Ax 0.3.9.

ax/modelbridge/tests/test_alebo_strategy.py::ALEBOStrategyTest::test_factory_functions
ax/modelbridge/tests/test_registry.py::ModelRegistryTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `ALEBO`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/modelbridge/tests/test_base_modelbridge.py::BaseModelBridgeTest::test_ModelBridge
  /build/source/ax/utils/testing/modeling_stubs.py:618: RuntimeWarning:
  
  invalid value encountered in sqrt

ax/modelbridge/tests/test_cross_validation.py::CrossValidationTest::test_AssessModelFit
ax/modelbridge/tests/test_cross_validation.py::CrossValidationTest::test_ComputeDiagnostics
ax/modelbridge/tests/test_cross_validation.py::CrossValidationTest::test_HasGoodOptConfigModelFit
  /build/source/ax/utils/stats/model_fit_stats.py:235: ConstantInputWarning:
  
  An input array is constant; the correlation coefficient is not defined.

ax/modelbridge/tests/test_cross_validation.py::CrossValidationTest::test_AssessModelFit
ax/modelbridge/tests/test_cross_validation.py::CrossValidationTest::test_ComputeDiagnostics
ax/modelbridge/tests/test_cross_validation.py::CrossValidationTest::test_HasGoodOptConfigModelFit
  /build/source/ax/utils/stats/model_fit_stats.py:243: ConstantInputWarning:
  
  An input array is constant; the correlation coefficient is not defined.

ax/modelbridge/tests/test_factory.py: 6 warnings
ax/modelbridge/tests/test_generation_node.py: 3 warnings
ax/modelbridge/tests/test_generation_strategy.py: 7 warnings
ax/modelbridge/tests/test_model_fit_metrics.py: 2 warnings
ax/modelbridge/tests/test_model_spec.py: 2 warnings
ax/modelbridge/tests/test_registry.py: 6 warnings
ax/modelbridge/tests/test_robust_modelbridge.py: 1 warning
ax/models/tests/test_botorch_model.py: 22 warnings
ax/models/tests/test_posterior_mean.py: 1 warning
ax/plot/tests/test_feature_importances.py: 1 warning
ax/plot/tests/test_traces.py: 1 warning
ax/service/tests/test_report_utils.py: 3 warnings
ax/utils/sensitivity/tests/test_sensitivity.py: 7 warnings
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `BotorchModel`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/modelbridge/tests/test_factory.py::ModelBridgeFactoryTestSingleObjective::test_MTGP_LEGACY
  /nix/store/42194l1wgm04r0iw33p8whqd80c1k5b2-python3.12-linear-operator-0.5.2/lib/python3.12/site-packages/linear_operator/utils/interpolation.py:71: UserWarning:
  
  torch.sparse.SparseTensor(indices, values, shape, *, device=) is deprecated.  Please use torch.sparse_coo_tensor(indices, values, shape, dtype=, device=). (Triggered internally at /build/source/torch/csrc/utils/tensor_new.cpp:618.)

ax/modelbridge/tests/test_factory.py: 4 warnings
ax/modelbridge/tests/test_generation_node.py: 1 warning
ax/modelbridge/tests/test_registry.py: 2 warnings
ax/modelbridge/tests/test_torch_moo_modelbridge.py: 6 warnings
ax/models/tests/test_torch_model_utils.py: 8 warnings
ax/service/tests/test_report_utils.py: 3 warnings
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/models/utils/assorted.py:194: UserWarning:
  
  std(): degrees of freedom is <= 0. Correction should be strictly less than the reduction factor (input numel divided by output numel). (Triggered internally at /build/source/aten/src/ATen/native/ReduceOps.cpp:1760.)

ax/modelbridge/tests/test_factory.py: 2 warnings
ax/modelbridge/tests/test_generation_strategy.py: 1 warning
ax/modelbridge/tests/test_registry.py: 8 warnings
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/acquisition/cached_cholesky.py:89: RuntimeWarning:
  
  `cache_root` is only supported for GPyTorchModels that are not MultiTask models and don't produce a TransformedPosterior. Got a model of type <class 'botorch.models.model_list_gp_regression.ModelListGP'>. Setting `cache_root = False`.

ax/modelbridge/tests/test_factory.py::ModelBridgeFactoryTestMultiObjective::test_data_error_and_get_multi_obj_exp
  /build/source/ax/utils/common/testutils.py:365: DeprecationWarning:
  
  It is deprecated to return a value that is not None from a test case (<bound method ModelBridgeFactoryTestMultiObjective.test_data_error_and_get_multi_obj_exp of <ax.modelbridge.tests.test_factory.ModelBridgeFactoryTestMultiObjective testMethod=test_data_error_and_get_multi_obj_exp>>)

ax/modelbridge/tests/test_generation_strategy.py: 12 warnings
ax/service/tests/test_best_point.py: 2 warnings
ax/service/tests/test_best_point_utils.py: 5 warnings
ax/service/tests/test_interactive_loop.py: 1 warning
ax/service/tests/test_report_utils.py: 2 warnings
  /build/source/ax/core/data.py:286: FutureWarning:
  
  The behavior of DataFrame concatenation with empty or all-NA entries is deprecated. In a future version, this will no longer exclude empty or all-NA columns when determining the result dtypes. To retain the old behavior, exclude the relevant entries before the concat operation.

ax/modelbridge/tests/test_hierarchical_search_space.py::TestHierarchicalSearchSpace::test_with_non_hierarchical_hss
ax/modelbridge/tests/test_hierarchical_search_space.py::TestHierarchicalSearchSpace::test_with_simple_hss
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
ax/models/torch/tests/test_sebo.py::TestSebo::test_optimize_l0
ax/utils/sensitivity/tests/test_sensitivity.py::SensitivityAnalysisTest::test_SobolGPSampling
  /nix/store/42194l1wgm04r0iw33p8whqd80c1k5b2-python3.12-linear-operator-0.5.2/lib/python3.12/site-packages/linear_operator/utils/cholesky.py:40: NumericalWarning:
  
  A not p.d., added jitter of 1.0e-08 to the diagonal

ax/modelbridge/tests/test_modelbridge_utils.py::TestModelBridgeUtils::test_feasible_hypervolume
  /build/source/ax/modelbridge/tests/test_modelbridge_utils.py:172: DeprecationWarning:
  
  Passing `metrics` and `minimize` as input to the `MultiObjective` constructor will soon be deprecated. Instead, pass a list of `objectives`. This will become an error in the future.

ax/modelbridge/tests/test_pairwise_modelbridge.py::PairwiseModelBridgeTest::test_PairwiseModelBridge
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/acquisition/cached_cholesky.py:89: RuntimeWarning:
  
  `cache_root` is only supported for GPyTorchModels that are not MultiTask models and don't produce a TransformedPosterior. Got a model of type <class 'botorch.models.pairwise_gp.PairwiseGP'>. Setting `cache_root = False`.

ax/modelbridge/tests/test_prediction_utils.py: 8 warnings
ax/modelbridge/transforms/tests/test_winsorize_transform.py: 10 warnings
ax/service/tests/test_managed_loop.py: 12 warnings
  /build/source/ax/modelbridge/transforms/winsorize.py:318: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/tests/test_registry.py::ModelRegistryTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
  /build/source/ax/models/torch/alebo.py:434: DeprecationWarning:
  
  `get_fitted_model` from ax.models.torch.alebo.py is deprecated and should be removed in Ax 0.3.9.

ax/modelbridge/tests/test_registry.py::ModelRegistryTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
  /build/source/ax/models/torch/alebo.py:485: DeprecationWarning:
  
  `get_map_model` from ax.models.torch.alebo.py is deprecated and should be removed in Ax 0.3.9.

ax/modelbridge/tests/test_registry.py: 12 warnings
ax/models/tests/test_alebo.py: 16 warnings
  /build/source/ax/models/torch/alebo.py:339: DeprecationWarning:
  
  ALEBOGP is deprecated and should be removed in Ax 0.3.9. SAASBO (Models.SAASBO from ax.modelbridge.registry) likely provides better performance.

ax/modelbridge/tests/test_registry.py: 12 warnings
ax/models/tests/test_alebo.py: 16 warnings
  /build/source/ax/models/torch/alebo.py:266: DeprecationWarning:
  
  ALEBOKernel is deprecated and should be removed in Ax 0.3.9.

ax/modelbridge/tests/test_registry.py: 10 warnings
ax/models/tests/test_alebo.py: 5 warnings
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/optim/utils/timeout.py:82: OptimizeWarning:
  
  Unknown solver options: maxiter

ax/modelbridge/tests/test_registry.py::ModelRegistryTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
  /build/source/ax/models/torch/alebo.py:532: DeprecationWarning:
  
  laplace_sample_U is deprecated and should be removed in Ax 0.3.9.

ax/modelbridge/tests/test_registry.py: 3 warnings
ax/models/tests/test_alebo.py: 25 warnings
  /build/source/ax/models/torch/alebo.py:554: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/tests/test_registry.py::ModelRegistryTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBOGP
  /build/source/ax/models/torch/alebo.py:601: DeprecationWarning:
  
  `get_batch_model` from ax.models.torch.alebo.py is deprecated and should be removed in Ax 0.3.9.

ax/modelbridge/tests/test_registry.py::ModelRegistryTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
  /nix/store/pn0xqrvfqf7cri031497b7y3nprfjyx7-python3.12-torch-2.2.2/lib/python3.12/site-packages/torch/nn/modules/module.py:836: UserWarning:
  
  The .grad attribute of a Tensor that is not a leaf Tensor is being accessed. Its .grad attribute won't be populated during autograd.backward(). If you indeed want the .grad field to be populated for a non-leaf Tensor, use .retain_grad() on the non-leaf Tensor. If you access the non-leaf Tensor by mistake, make sure you access the leaf Tensor instead. See github.com/pytorch/pytorch/pull/30531 for more informations. (Triggered internally at /build/source/build/aten/src/ATen/core/TensorBody.h:489.)

ax/modelbridge/tests/test_rembo_strategy.py::REMBOStrategyTest::test_REMBOStrategy
  /build/source/ax/modelbridge/strategies/rembo.py:197: UserWarning:
  
  Creating a tensor from a list of numpy.ndarrays is extremely slow. Please consider converting the list to a single numpy.ndarray with numpy.array() before converting to a tensor. (Triggered internally at /build/source/torch/csrc/utils/tensor_new.cpp:275.)

ax/modelbridge/tests/test_rembo_strategy.py::REMBOStrategyTest::test_REMBOStrategy
ax/modelbridge/tests/test_rembo_strategy.py::REMBOStrategyTest::test_REMBOStrategy
ax/models/tests/test_rembo.py::REMBOTest::test_REMBOModel
  /build/source/ax/models/torch/rembo.py:50: DeprecationWarning:
  
  REMBO is deprecated and does not guarantee correctness. It will be removed in Ax 0.3.9.

ax/modelbridge/tests/test_rembo_strategy.py::REMBOStrategyTest::test_REMBOStrategy
ax/modelbridge/tests/test_rembo_strategy.py::REMBOStrategyTest::test_REMBOStrategy
ax/models/tests/test_rembo.py::REMBOTest::test_REMBOModel
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `REMBO`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/modelbridge/tests/test_torch_modelbridge.py: 2 warnings
ax/plot/tests/test_pareto_utils.py: 3 warnings
ax/service/tests/test_best_point.py: 3 warnings
ax/service/tests/test_best_point_utils.py: 3 warnings
ax/service/tests/test_report_utils.py: 2 warnings
  /build/source/ax/utils/testing/core_stubs.py:744: DeprecationWarning:
  
  Passing `metrics` and `minimize` as input to the `MultiObjective` constructor will soon be deprecated. Instead, pass a list of `objectives`. This will become an error in the future.

ax/modelbridge/tests/test_torch_moo_modelbridge.py::MultiObjectiveTorchModelBridgeTest::test_status_quo_for_non_monolithic_data
  /build/source/ax/modelbridge/torch.py:131: UserWarning:
  
  `end_time is not consistent and being discarded from observation data

ax/modelbridge/tests/test_torch_moo_modelbridge.py::MultiObjectiveTorchModelBridgeTest::test_status_quo_for_non_monolithic_data
  /build/source/ax/modelbridge/torch.py:131: UserWarning:
  
  `start_time is not consistent and being discarded from observation data

ax/modelbridge/tests/test_utils.py::TestModelbridgeUtils::test_feasible_hypervolume
  /build/source/ax/modelbridge/tests/test_utils.py:237: DeprecationWarning:
  
  Passing `metrics` and `minimize` as input to the `MultiObjective` constructor will soon be deprecated. Instead, pass a list of `objectives`. This will become an error in the future.

ax/modelbridge/transforms/tests/test_log_y_transform.py::LogYTransformTest::test_TransformObservations
ax/modelbridge/transforms/tests/test_log_y_transform.py::LogYTransformTest::test_TransformObservations
  /build/source/ax/modelbridge/transforms/log_y.py:124: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/transforms/tests/test_log_y_transform.py::LogYTransformTest::test_TransformObservations
ax/modelbridge/transforms/tests/test_log_y_transform.py::LogYTransformTest::test_TransformObservations
  /build/source/ax/modelbridge/transforms/log_y.py:125: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/transforms/tests/test_power_y_transform.py: 21 warnings
  /build/source/ax/modelbridge/transforms/power_transform_y.py:87: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/transforms/tests/test_power_y_transform.py::PowerTransformYTest::test_ComputeInverseBounds
ax/modelbridge/transforms/tests/test_power_y_transform.py::PowerTransformYTest::test_ComputeInverseBounds
  /build/source/ax/modelbridge/transforms/tests/test_power_y_transform.py:132: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/transforms/tests/test_power_y_transform.py::PowerTransformYTest::test_ComputeInverseBounds
ax/modelbridge/transforms/tests/test_power_y_transform.py::PowerTransformYTest::test_ComputeInverseBounds
  /build/source/ax/modelbridge/transforms/tests/test_power_y_transform.py:144: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/transforms/tests/test_power_y_transform.py::PowerTransformYTest::test_MatchCIWidth
ax/modelbridge/transforms/tests/test_power_y_transform.py::PowerTransformYTest::test_MatchCIWidth
  /build/source/ax/modelbridge/transforms/tests/test_power_y_transform.py:173: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/transforms/tests/test_power_y_transform.py::PowerTransformYTest::test_MatchCIWidth
ax/modelbridge/transforms/tests/test_power_y_transform.py::PowerTransformYTest::test_MatchCIWidth
  /build/source/ax/modelbridge/transforms/tests/test_power_y_transform.py:174: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/transforms/tests/test_power_y_transform.py: 12 warnings
  /build/source/ax/modelbridge/transforms/power_transform_y.py:110: DeprecationWarning:
  
  Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)

ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformObservationFeatures
ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformSearchSpace
ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformSearchSpaceWithFixedParam
ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_w_robust_search_space
  /build/source/ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py:34: AxParameterWarning:
  
  `is_ordered` is not specified for `ChoiceParameter` "b". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `is_ordered` during `ChoiceParameter` construction.

ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformObservationFeatures
ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformSearchSpace
ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformSearchSpaceWithFixedParam
ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_w_robust_search_space
  /build/source/ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py:34: AxParameterWarning:
  
  `sort_values` is not specified for `ChoiceParameter` "b". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `sort_values` during `ChoiceParameter` construction.

ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformSearchSpace
  /build/source/ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py:83: AxParameterWarning:
  
  `is_ordered` is not specified for `ChoiceParameter` "arms". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `is_ordered` during `ChoiceParameter` construction.

ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformSearchSpace
  /build/source/ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py:83: AxParameterWarning:
  
  `sort_values` is not specified for `ChoiceParameter` "arms". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `sort_values` during `ChoiceParameter` construction.

ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_TransformSearchSpace
  /build/source/ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py:94: AxParameterWarning:
  
  `sort_values` is not specified for `ChoiceParameter` "arms". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `sort_values` during `ChoiceParameter` construction.

ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_w_robust_search_space
  /build/source/ax/utils/testing/core_stubs.py:1111: AxParameterWarning:
  
  `is_ordered` is not specified for `ChoiceParameter` "c". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `is_ordered` during `ChoiceParameter` construction.

ax/modelbridge/transforms/tests/test_search_space_to_choice_transform.py::SearchSpaceToChoiceTest::test_w_robust_search_space
  /build/source/ax/utils/testing/core_stubs.py:1111: AxParameterWarning:
  
  `sort_values` is not specified for `ChoiceParameter` "c". Defaulting to `False` for parameters of `ParameterType` STRING. To override this behavior (or avoid this warning), specify `sort_values` during `ChoiceParameter` construction.

ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py: 14 warnings
  /build/source/ax/modelbridge/transforms/winsorize.py:124: DeprecationWarning:
  
  Winsorization received an out-of-date `transform_config`, containing the following deprecated keys: {'winsorization_upper'}. Please update the config according to the docs of `ax.modelbridge.transforms.winsorize.Winsorize`.

ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py: 98 warnings
  /build/source/ax/modelbridge/transforms/winsorize.py:492: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_Init
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_InitPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_PrintDeprecationWarning
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservations
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsDifferentLowerUpper
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_ValueError
  /build/source/ax/modelbridge/transforms/winsorize.py:124: DeprecationWarning:
  
  Winsorization received an out-of-date `transform_config`, containing the following deprecated keys: {'winsorization_lower'}. Please update the config according to the docs of `ax.modelbridge.transforms.winsorize.Winsorize`.

ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_Init
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_InitPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_PrintDeprecationWarning
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservations
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsDifferentLowerUpper
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_ValueError
  /build/source/ax/modelbridge/transforms/winsorize.py:124: DeprecationWarning:
  
  Winsorization received an out-of-date `transform_config`, containing the following deprecated keys: {'percentile_bounds', 'winsorization_upper'}. Please update the config according to the docs of `ax.modelbridge.transforms.winsorize.Winsorize`.

ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_Init
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_InitPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_PrintDeprecationWarning
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservations
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsDifferentLowerUpper
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_ValueError
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_ValueError
  /build/source/ax/modelbridge/transforms/winsorize.py:124: DeprecationWarning:
  
  Winsorization received an out-of-date `transform_config`, containing the following deprecated keys: {'percentile_bounds', 'winsorization_lower'}. Please update the config according to the docs of `ax.modelbridge.transforms.winsorize.Winsorize`.

ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_Init
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_InitPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_PrintDeprecationWarning
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservations
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsDifferentLowerUpper
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_ValueError
  /build/source/ax/modelbridge/transforms/winsorize.py:124: DeprecationWarning:
  
  Winsorization received an out-of-date `transform_config`, containing the following deprecated keys: {'winsorization_upper', 'winsorization_lower'}. Please update the config according to the docs of `ax.modelbridge.transforms.winsorize.Winsorize`.

ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_Init
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_InitPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_PrintDeprecationWarning
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservations
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsDifferentLowerUpper
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_TransformObservationsPercentileBounds
ax/modelbridge/transforms/tests/test_winsorize_legacy_transform.py::WinsorizeTransformTestLegacy::test_ValueError
  /build/source/ax/modelbridge/transforms/winsorize.py:124: DeprecationWarning:
  
  Winsorization received an out-of-date `transform_config`, containing the following deprecated keys: {'percentile_bounds', 'winsorization_upper', 'winsorization_lower'}. Please update the config according to the docs of `ax.modelbridge.transforms.winsorize.Winsorize`.

ax/modelbridge/transforms/tests/test_winsorize_transform.py: 78 warnings
  /build/source/ax/modelbridge/transforms/winsorize.py:182: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/transforms/tests/test_winsorize_transform.py: 108 warnings
  /build/source/ax/modelbridge/transforms/winsorize.py:198: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_relative_constraints
  /build/source/ax/modelbridge/transforms/winsorize.py:309: UserWarning:
  
  Automatic winsorization isn't supported for a `ScalarizedOutcomeConstraint`. Specify the winsorization settings manually if you want to winsorize metric a.

ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_relative_constraints
  /build/source/ax/modelbridge/transforms/winsorize.py:309: UserWarning:
  
  Automatic winsorization isn't supported for a `ScalarizedOutcomeConstraint`. Specify the winsorization settings manually if you want to winsorize metric b.

ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorization_with_optimization_config
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorization_with_optimization_config
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorization_with_optimization_config
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorization_with_optimization_config
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorization_with_optimization_config
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorization_with_optimization_config
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorization_with_optimization_config
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorization_with_optimization_config
  /build/source/ax/modelbridge/transforms/winsorize.py:275: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
  /build/source/ax/modelbridge/transforms/tests/test_winsorize_transform.py:290: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
  /build/source/ax/modelbridge/transforms/tests/test_winsorize_transform.py:298: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
  /build/source/ax/modelbridge/transforms/tests/test_winsorize_transform.py:305: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
  /build/source/ax/modelbridge/transforms/tests/test_winsorize_transform.py:313: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
ax/modelbridge/transforms/tests/test_winsorize_transform.py::WinsorizeTransformTest::test_winsorize_outcome_constraints
  /build/source/ax/modelbridge/transforms/tests/test_winsorize_transform.py:321: DeprecationWarning:
  
  the `interpolation=` argument to percentile was renamed to `method=`, which has additional options.
  Users of the modes 'nearest', 'lower', 'higher', or 'midpoint' are encouraged to review the method they used. (Deprecated NumPy 1.22)

ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
  /build/source/ax/models/torch/alebo.py:694: DeprecationWarning:
  
  `ei_or_nei` from ax.models.torch.alebo.py is deprecated and should be removed in Ax 0.5.0.

ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
  /build/source/ax/models/torch/alebo.py:743: DeprecationWarning:
  
  `alebo_acqf_optimizer` is deprecated and should be removed in Ax 0.3.9.

ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/optim/initializers.py:1007: BadInitialCandidatesWarning:
  
  All acquisition values for raw sampled points are nonpositive, so initial conditions are being selected randomly.

ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBOGP
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBOGP
  /build/source/ax/models/torch/alebo.py:642: DeprecationWarning:
  
  `extract_map_statedict` from ax.models.torch.alebo.py is deprecated and should be removed in Ax 0.3.9.

ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_ALEBO
ax/models/tests/test_alebo.py::ALEBOTest::test_Acq
  /nix/store/98hvmrbzc3fxipq61wcybk379l8isdmd-python3.12-gpytorch-1.11/lib/python3.12/site-packages/gpytorch/models/exact_gp.py:284: GPInputWarning:
  
  The input matches the stored training data. Did you forget to call model.train()?

ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_acquisition_func
  /nix/store/42194l1wgm04r0iw33p8whqd80c1k5b2-python3.12-linear-operator-0.5.2/lib/python3.12/site-packages/linear_operator/utils/cholesky.py:40: NumericalWarning:
  
  A not p.d., added jitter of 1.0e-06 to the diagonal

ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model
ax/models/tests/test_botorch_moo_defaults.py::FrontierEvaluatorTest::test_pareto_frontier_evaluator_predict
ax/models/tests/test_botorch_moo_defaults.py::FrontierEvaluatorTest::test_pareto_frontier_evaluator_raw
ax/models/tests/test_botorch_moo_defaults.py::FrontierEvaluatorTest::test_pareto_frontier_evaluator_with_outcome_constraints
ax/models/tests/test_botorch_moo_defaults.py::FrontierEvaluatorTest::test_pareto_frontier_raise_error_when_missing_data
  /nix/store/98hvmrbzc3fxipq61wcybk379l8isdmd-python3.12-gpytorch-1.11/lib/python3.12/site-packages/gpytorch/likelihoods/noise_models.py:148: NumericalWarning:
  
  Very small noise values detected. This will likely lead to numerical instabilities. Rounding small noise values up to 0.0001.

ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_helpers
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_multifidelity
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_multifidelity
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_multifidelity
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch_MultiFidelity
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch_MultiFidelity
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch_MultiFidelity
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_instantiate_MES
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/models/gp_regression_fidelity.py:109: DeprecationWarning:
  
  The `data_fidelity` argument is deprecated and will be removed in a future release. Please use `data_fidelities` instead.

ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_helpers
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_helpers
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_multifidelity
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_multifidelity
ax/models/tests/test_botorch_kg.py::KnowledgeGradientTest::test_KnowledgeGradient_multifidelity
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `KnowledgeGradient`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch_MultiFidelity
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch_MultiFidelity
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_MaxValueEntropySearch_MultiFidelity
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_instantiate_MES
ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_instantiate_MES
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `MaxValueEntropySearch`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_instantiate_MES
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/models/gpytorch.py:484: BotorchTensorDimensionWarning:
  
  Non-strict enforcement of botorch tensor conventions. The following error would have been raised with strict enforcement: Expected X and Y to have the same number of dimensions (got X with dimension 2 and Y with dimension 3).

ax/models/tests/test_botorch_mes.py::MaxValueEntropySearchTest::test_instantiate_MES
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/models/gpytorch.py:246: BotorchTensorDimensionWarning:
  
  Non-strict enforcement of botorch tensor conventions. The following error would have been raised with strict enforcement: Expected X and Y to have the same number of dimensions (got X with dimension 2 and Y with dimension 3).

ax/models/tests/test_botorch_model.py::BotorchModelTest::test_BotorchModel
ax/models/tests/test_botorch_model.py::BotorchModelTest::test_BotorchModel
ax/models/tests/test_botorch_model.py::BotorchModelTest::test_BotorchModel_double
ax/models/tests/test_botorch_model.py::BotorchModelTest::test_BotorchModel_double
  /build/source/ax/models/tests/test_botorch_model.py:362: UserWarning:
  
  To copy construct from a tensor, it is recommended to use sourceTensor.clone().detach() or sourceTensor.clone().detach().requires_grad_(True), rather than torch.tensor(sourceTensor).

ax/models/tests/test_cbo_lcea.py::LCEABOTest::test_LCEABO
ax/models/tests/test_cbo_lcea.py::LCEABOTest::test_LCEABO
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `LCEABO`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/models/tests/test_cbo_lcem.py::LCEMBOTest::test_LCEMBO
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `LCEMBO`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/models/tests/test_cbo_sac.py::SACBOTest::test_SACBO
ax/models/tests/test_cbo_sac.py::SACBOTest::test_SACBO
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `SACBO`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/models/tests/test_fully_bayesian.py: 57 warnings
  /build/source/ax/models/torch/botorch.py:258: DeprecationWarning:
  
  The legacy `BotorchModel` and its subclasses, including the currentclass `FullyBayesianBotorchModel`, slated for deprecation. These models will not be supported going forward and may be fully removed in a future release. Please consider using the Modular BoTorch Model (MBM) setup (ax/models/torch/botorch_modular) instead. If you run into a use case that is not supported by MBM, please raise this with an issue at https://github.com/facebook/Ax

ax/models/tests/test_posterior_mean.py::PosteriorMeanTest::test_GetPosteriorMean
ax/models/tests/test_posterior_mean.py::PosteriorMeanTest::test_GetPosteriorMean
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/models/utils/assorted.py:174: InputDataWarning:
  
  Input data is not contained to the unit cube. Please consider min-max scaling the input data.

ax/models/tests/test_posterior_mean.py::PosteriorMeanTest::test_GetPosteriorMean
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/models/utils/assorted.py:202: InputDataWarning:
  
  Input data is not standardized (mean = tensor([3.5000], dtype=torch.float64), std = tensor([0.7071], dtype=torch.float64)). Please consider scaling the input to zero mean and unit variance.

ax/models/tests/test_posterior_mean.py::PosteriorMeanTest::test_GetPosteriorMean
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/models/utils/assorted.py:202: InputDataWarning:
  
  Input data is not standardized (mean = tensor([3.5000, 3.5000], dtype=torch.float64), std = tensor([0.7071, 0.7071], dtype=torch.float64)). Please consider scaling the input to zero mean and unit variance.

ax/models/tests/test_sobol.py: 18 warnings
  /nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/lib/python3.12/unittest/case.py:589: DeprecationWarning:
  
  `alltrue` is deprecated as of NumPy 1.25.0, and will be removed in NumPy 2.0. Please use `all` instead.

ax/models/torch/tests/test_sebo.py::TestSebo::test_init
ax/models/torch/tests/test_sebo.py::TestSebo::test_optimize_l0
ax/models/torch/tests/test_sebo.py::TestSebo::test_optimize_l1
  /nix/store/z8511cnwims1069rbmsil5rwi7k54sf1-python3.12-botorch-0.11.0/lib/python3.12/site-packages/botorch/acquisition/cached_cholesky.py:89: RuntimeWarning:
  
  `cache_root` is only supported for GPyTorchModels that are not MultiTask models and don't produce a TransformedPosterior. Got a model of type <class 'botorch.models.model.ModelList'>. Setting `cache_root = False`.

ax/plot/tests/test_feature_importances.py: 4 warnings
ax/plot/tests/test_tile_fitted.py: 6 warnings
  /nix/store/iivx0bl07hm2hm8l6ivlr52gbchxywhy-python3.12-plotly-5.21.0/lib/python3.12/site-packages/plotly/basedatatypes.py:2314: DeprecationWarning:
  
  The append_trace method is deprecated and will be removed in a future version.
  Please use the add_trace method with the row and col parameters.

ax/plot/tests/test_traces.py: 2 warnings
ax/service/tests/test_report_utils.py: 18 warnings
  /build/source/ax/plot/trace.py:855: FutureWarning:
  
  DataFrame.fillna with 'method' is deprecated and will raise in a future version. Use obj.ffill() or obj.bfill() instead.

ax/service/tests/test_report_utils.py::ReportUtilsTest::test_get_standard_plots_map_data
  /build/source/ax/service/utils/report_utils.py:542: RuntimeWarning:
  
  invalid value encountered in divide

ax/utils/stats/tests/test_statstools.py::RelativizeDataTest::test_relativize_data
ax/utils/stats/tests/test_statstools.py::RelativizeDataTest::test_relativize_data
ax/utils/stats/tests/test_statstools.py::RelativizeDataTest::test_relativize_data
ax/utils/stats/tests/test_statstools.py::RelativizeDataTest::test_relativize_data
  /build/source/ax/utils/stats/statstools.py:415: FutureWarning:
  
  When grouping with a length-1 list-like, you will need to pass a length-1 tuple to get_group in a future version of pandas. Pass `(name,)` instead of `name` to silence this warning.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/analysis/helpers/tests/test_cross_validation_helpers.py::TestCrossValidationHelpers::test_get_min_max_with_errors - SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a...
FAILED ax/analysis/helpers/tests/test_cross_validation_helpers.py::TestCrossValidationHelpers::test_obs_vs_pred_dropdown_plot - SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a...
FAILED ax/analysis/helpers/tests/test_cross_validation_helpers.py::TestCrossValidationHelpers::test_store_df_to_file - SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a...
FAILED ax/analysis/helpers/tests/test_cross_validation_helpers.py::TestCrossValidationHelpers::test_store_plot_as_dict - SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a...
FAILED ax/analysis/helpers/tests/test_cv_consistency_checks.py::TestCVConsistencyCheck::test_error_scatter_data_branin - SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a...
FAILED ax/analysis/helpers/tests/test_cv_consistency_checks.py::TestCVConsistencyCheck::test_error_scatter_trace_branin - SystemError: <sys.legacy_event_handler object at 0x7ffe56aefdb0> returned a...
=== 6 failed, 1103 passed, 6 deselected, 1268 warnings in 398.83s (0:06:38) ====
/nix/store/558iw5j1bk7z6wrg8cp96q2rx03jqj1v-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
```
Result of `nixpkgs-review pr 310513` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.ax
- python312Packages.ax.dist

  2 packages built:

- python311Packages.ax
- python311Packages.ax.dist
