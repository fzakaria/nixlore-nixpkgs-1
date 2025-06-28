From: "tcb678" <tcb678@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.accelerate: failure on darwin
Date: Sat, 28 Jun 2025 19:19:42 +0000
Message-ID: <420372.c3015992393@nixpkgs.nixlore.dev>
In-Reply-To: <420372@nixpkgs.nixlore.dev>
References: <420372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420372#issuecomment-3015992393
X-GitHub-Login: tcb678
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@tcb678](https://github.com/tcb678) Could you try running `nix build github:r-ryantm/nixpkgs/9514b6618c9a60c54298e07d415c85b5c790623f#python3Packages.accelerate` again? I’m unable to reproduce the issue either locally or in the [GitHub Action](https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/15947233954).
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
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rs9s1bgcg3zwiynjs56n558ymjssvzfi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/utils/stale.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/67lz3s3a5bnqhv5k1wid9dnr6zz25lzn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating src/accelerate.egg-info
writing src/accelerate.egg-info/PKG-INFO
writing dependency_links to src/accelerate.egg-info/dependency_links.txt
writing entry points to src/accelerate.egg-info/entry_points.txt
writing requirements to src/accelerate.egg-info/requires.txt
writing top-level names to src/accelerate.egg-info/top_level.txt
writing manifest file 'src/accelerate.egg-info/SOURCES.txt'
reading manifest file 'src/accelerate.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'src/accelerate.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/67lz3s3a5bnqhv5k1wid9dnr6zz25lzn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/accelerate
copying src/accelerate/logging.py -> build/lib/accelerate
copying src/accelerate/hooks.py -> build/lib/accelerate
copying src/accelerate/local_sgd.py -> build/lib/accelerate
copying src/accelerate/data_loader.py -> build/lib/accelerate
copying src/accelerate/__init__.py -> build/lib/accelerate
copying src/accelerate/launchers.py -> build/lib/accelerate
copying src/accelerate/optimizer.py -> build/lib/accelerate
copying src/accelerate/inference.py -> build/lib/accelerate
copying src/accelerate/scheduler.py -> build/lib/accelerate
copying src/accelerate/accelerator.py -> build/lib/accelerate
copying src/accelerate/big_modeling.py -> build/lib/accelerate
copying src/accelerate/tracking.py -> build/lib/accelerate
copying src/accelerate/state.py -> build/lib/accelerate
copying src/accelerate/memory_utils.py -> build/lib/accelerate
copying src/accelerate/checkpointing.py -> build/lib/accelerate
creating build/lib/accelerate/test_utils
copying src/accelerate/test_utils/__init__.py -> build/lib/accelerate/test_utils
copying src/accelerate/test_utils/examples.py -> build/lib/accelerate/test_utils
copying src/accelerate/test_utils/testing.py -> build/lib/accelerate/test_utils
copying src/accelerate/test_utils/training.py -> build/lib/accelerate/test_utils
creating build/lib/accelerate/utils
copying src/accelerate/utils/deepspeed.py -> build/lib/accelerate/utils
copying src/accelerate/utils/memory.py -> build/lib/accelerate/utils
copying src/accelerate/utils/constants.py -> build/lib/accelerate/utils
copying src/accelerate/utils/__init__.py -> build/lib/accelerate/utils
copying src/accelerate/utils/other.py -> build/lib/accelerate/utils
copying src/accelerate/utils/rich.py -> build/lib/accelerate/utils
copying src/accelerate/utils/tqdm.py -> build/lib/accelerate/utils
copying src/accelerate/utils/random.py -> build/lib/accelerate/utils
copying src/accelerate/utils/imports.py -> build/lib/accelerate/utils
copying src/accelerate/utils/operations.py -> build/lib/accelerate/utils
copying src/accelerate/utils/ao.py -> build/lib/accelerate/utils
copying src/accelerate/utils/launch.py -> build/lib/accelerate/utils
copying src/accelerate/utils/environment.py -> build/lib/accelerate/utils
copying src/accelerate/utils/transformer_engine.py -> build/lib/accelerate/utils
copying src/accelerate/utils/versions.py -> build/lib/accelerate/utils
copying src/accelerate/utils/dataclasses.py -> build/lib/accelerate/utils
copying src/accelerate/utils/bnb.py -> build/lib/accelerate/utils
copying src/accelerate/utils/modeling.py -> build/lib/accelerate/utils
copying src/accelerate/utils/torch_xla.py -> build/lib/accelerate/utils
copying src/accelerate/utils/offload.py -> build/lib/accelerate/utils
copying src/accelerate/utils/megatron_lm.py -> build/lib/accelerate/utils
copying src/accelerate/utils/fsdp_utils.py -> build/lib/accelerate/utils
creating build/lib/accelerate/commands
copying src/accelerate/commands/merge.py -> build/lib/accelerate/commands
copying src/accelerate/commands/env.py -> build/lib/accelerate/commands
copying src/accelerate/commands/to_fsdp2.py -> build/lib/accelerate/commands
copying src/accelerate/commands/__init__.py -> build/lib/accelerate/commands
copying src/accelerate/commands/test.py -> build/lib/accelerate/commands
copying src/accelerate/commands/launch.py -> build/lib/accelerate/commands
copying src/accelerate/commands/tpu.py -> build/lib/accelerate/commands
copying src/accelerate/commands/utils.py -> build/lib/accelerate/commands
copying src/accelerate/commands/estimate.py -> build/lib/accelerate/commands
copying src/accelerate/commands/accelerate_cli.py -> build/lib/accelerate/commands
creating build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/test_sync.py -> build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/test_script.py -> build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/test_distributed_data_loop.py -> build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/__init__.py -> build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/test_notebook.py -> build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/test_ddp_comm_hook.py -> build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/test_ops.py -> build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/test_cli.py -> build/lib/accelerate/test_utils/scripts
copying src/accelerate/test_utils/scripts/test_merge_weights.py -> build/lib/accelerate/test_utils/scripts
creating build/lib/accelerate/test_utils/scripts/external_deps
copying src/accelerate/test_utils/scripts/external_deps/test_metrics.py -> build/lib/accelerate/test_utils/scripts/external_deps
copying src/accelerate/test_utils/scripts/external_deps/test_peak_memory_usage.py -> build/lib/accelerate/test_utils/scripts/external_deps
copying src/accelerate/test_utils/scripts/external_deps/test_pippy.py -> build/lib/accelerate/test_utils/scripts/external_deps
copying src/accelerate/test_utils/scripts/external_deps/__init__.py -> build/lib/accelerate/test_utils/scripts/external_deps
copying src/accelerate/test_utils/scripts/external_deps/test_ds_multiple_model.py -> build/lib/accelerate/test_utils/scripts/external_deps
copying src/accelerate/test_utils/scripts/external_deps/test_performance.py -> build/lib/accelerate/test_utils/scripts/external_deps
copying src/accelerate/test_utils/scripts/external_deps/test_zero3_integration.py -> build/lib/accelerate/test_utils/scripts/external_deps
copying src/accelerate/test_utils/scripts/external_deps/test_checkpointing.py -> build/lib/accelerate/test_utils/scripts/external_deps
creating build/lib/accelerate/commands/config
copying src/accelerate/commands/config/update.py -> build/lib/accelerate/commands/config
copying src/accelerate/commands/config/config.py -> build/lib/accelerate/commands/config
copying src/accelerate/commands/config/config_args.py -> build/lib/accelerate/commands/config
copying src/accelerate/commands/config/__init__.py -> build/lib/accelerate/commands/config
copying src/accelerate/commands/config/default.py -> build/lib/accelerate/commands/config
copying src/accelerate/commands/config/cluster.py -> build/lib/accelerate/commands/config
copying src/accelerate/commands/config/sagemaker.py -> build/lib/accelerate/commands/config
copying src/accelerate/commands/config/config_utils.py -> build/lib/accelerate/commands/config
creating build/lib/accelerate/commands/menu
copying src/accelerate/commands/menu/selection_menu.py -> build/lib/accelerate/commands/menu
copying src/accelerate/commands/menu/__init__.py -> build/lib/accelerate/commands/menu
copying src/accelerate/commands/menu/keymap.py -> build/lib/accelerate/commands/menu
copying src/accelerate/commands/menu/input.py -> build/lib/accelerate/commands/menu
copying src/accelerate/commands/menu/helpers.py -> build/lib/accelerate/commands/menu
copying src/accelerate/commands/menu/cursor.py -> build/lib/accelerate/commands/menu
installing to build/bdist.macosx-11.3-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-11.3-arm64/wheel
creating build/bdist.macosx-11.3-arm64/wheel/accelerate
copying build/lib/accelerate/logging.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/hooks.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/local_sgd.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
creating build/bdist.macosx-11.3-arm64/wheel/accelerate/test_utils
copying build/lib/accelerate/test_utils/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils
copying build/lib/accelerate/test_utils/examples.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils
creating build/bdist.macosx-11.3-arm64/wheel/accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/scripts/test_sync.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/scripts/test_script.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/scripts/test_distributed_data_loop.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/scripts/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
creating build/bdist.macosx-11.3-arm64/wheel/accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/external_deps/test_metrics.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/external_deps/test_peak_memory_usage.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/external_deps/test_pippy.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/external_deps/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/external_deps/test_ds_multiple_model.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/external_deps/test_performance.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/external_deps/test_zero3_integration.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/external_deps/test_checkpointing.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts/external_deps
copying build/lib/accelerate/test_utils/scripts/test_notebook.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/scripts/test_ddp_comm_hook.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/scripts/test_ops.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/scripts/test_cli.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/scripts/test_merge_weights.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils/scripts
copying build/lib/accelerate/test_utils/testing.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils
copying build/lib/accelerate/test_utils/training.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/test_utils
copying build/lib/accelerate/data_loader.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
creating build/bdist.macosx-11.3-arm64/wheel/accelerate/utils
copying build/lib/accelerate/utils/deepspeed.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/memory.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/constants.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/other.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/rich.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/tqdm.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/random.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/imports.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/operations.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/ao.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/launch.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/environment.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/transformer_engine.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/versions.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/dataclasses.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/bnb.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/modeling.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/torch_xla.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/offload.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/megatron_lm.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/utils/fsdp_utils.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/utils
copying build/lib/accelerate/launchers.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/optimizer.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/inference.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/scheduler.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
creating build/bdist.macosx-11.3-arm64/wheel/accelerate/commands
copying build/lib/accelerate/commands/merge.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
copying build/lib/accelerate/commands/env.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
creating build/bdist.macosx-11.3-arm64/wheel/accelerate/commands/config
copying build/lib/accelerate/commands/config/update.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/config
copying build/lib/accelerate/commands/config/config.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/config
copying build/lib/accelerate/commands/config/config_args.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/config
copying build/lib/accelerate/commands/config/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/config
copying build/lib/accelerate/commands/config/default.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/config
copying build/lib/accelerate/commands/config/cluster.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/config
copying build/lib/accelerate/commands/config/sagemaker.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/config
copying build/lib/accelerate/commands/config/config_utils.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/config
copying build/lib/accelerate/commands/to_fsdp2.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
copying build/lib/accelerate/commands/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
copying build/lib/accelerate/commands/test.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
copying build/lib/accelerate/commands/launch.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
copying build/lib/accelerate/commands/tpu.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
copying build/lib/accelerate/commands/utils.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
copying build/lib/accelerate/commands/estimate.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
creating build/bdist.macosx-11.3-arm64/wheel/accelerate/commands/menu
copying build/lib/accelerate/commands/menu/selection_menu.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/menu
copying build/lib/accelerate/commands/menu/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/menu
copying build/lib/accelerate/commands/menu/keymap.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/menu
copying build/lib/accelerate/commands/menu/input.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/menu
copying build/lib/accelerate/commands/menu/helpers.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/menu
copying build/lib/accelerate/commands/menu/cursor.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands/menu
copying build/lib/accelerate/commands/accelerate_cli.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate/commands
copying build/lib/accelerate/accelerator.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/big_modeling.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/tracking.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/state.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/memory_utils.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
copying build/lib/accelerate/checkpointing.py -> build/bdist.macosx-11.3-arm64/wheel/./accelerate
running install_egg_info
running egg_info
writing src/accelerate.egg-info/PKG-INFO
writing dependency_links to src/accelerate.egg-info/dependency_links.txt
writing entry points to src/accelerate.egg-info/entry_points.txt
writing requirements to src/accelerate.egg-info/requires.txt
writing top-level names to src/accelerate.egg-info/top_level.txt
reading manifest file 'src/accelerate.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'src/accelerate.egg-info/SOURCES.txt'
Copying src/accelerate.egg-info to build/bdist.macosx-11.3-arm64/wheel/./accelerate-1.8.1-py3.13.egg-info
running install_scripts
creating build/bdist.macosx-11.3-arm64/wheel/accelerate-1.8.1.dist-info/WHEEL
creating '/private/tmp/nix-build-python3.13-accelerate-1.8.1.drv-0/source/dist/.tmp-6i3bjtai/accelerate-1.8.1-py3-none-any.whl' and adding 'build/bdist.macosx-11.3-arm64/wheel' to it
adding 'accelerate/__init__.py'
adding 'accelerate/accelerator.py'
adding 'accelerate/big_modeling.py'
adding 'accelerate/checkpointing.py'
adding 'accelerate/data_loader.py'
adding 'accelerate/hooks.py'
adding 'accelerate/inference.py'
adding 'accelerate/launchers.py'
adding 'accelerate/local_sgd.py'
adding 'accelerate/logging.py'
adding 'accelerate/memory_utils.py'
adding 'accelerate/optimizer.py'
adding 'accelerate/scheduler.py'
adding 'accelerate/state.py'
adding 'accelerate/tracking.py'
adding 'accelerate/commands/__init__.py'
adding 'accelerate/commands/accelerate_cli.py'
adding 'accelerate/commands/env.py'
adding 'accelerate/commands/estimate.py'
adding 'accelerate/commands/launch.py'
adding 'accelerate/commands/merge.py'
adding 'accelerate/commands/test.py'
adding 'accelerate/commands/to_fsdp2.py'
adding 'accelerate/commands/tpu.py'
adding 'accelerate/commands/utils.py'
adding 'accelerate/commands/config/__init__.py'
adding 'accelerate/commands/config/cluster.py'
adding 'accelerate/commands/config/config.py'
adding 'accelerate/commands/config/config_args.py'
adding 'accelerate/commands/config/config_utils.py'
adding 'accelerate/commands/config/default.py'
adding 'accelerate/commands/config/sagemaker.py'
adding 'accelerate/commands/config/update.py'
adding 'accelerate/commands/menu/__init__.py'
adding 'accelerate/commands/menu/cursor.py'
adding 'accelerate/commands/menu/helpers.py'
adding 'accelerate/commands/menu/input.py'
adding 'accelerate/commands/menu/keymap.py'
adding 'accelerate/commands/menu/selection_menu.py'
adding 'accelerate/test_utils/__init__.py'
adding 'accelerate/test_utils/examples.py'
adding 'accelerate/test_utils/testing.py'
adding 'accelerate/test_utils/training.py'
adding 'accelerate/test_utils/scripts/__init__.py'
adding 'accelerate/test_utils/scripts/test_cli.py'
adding 'accelerate/test_utils/scripts/test_ddp_comm_hook.py'
adding 'accelerate/test_utils/scripts/test_distributed_data_loop.py'
adding 'accelerate/test_utils/scripts/test_merge_weights.py'
adding 'accelerate/test_utils/scripts/test_notebook.py'
adding 'accelerate/test_utils/scripts/test_ops.py'
adding 'accelerate/test_utils/scripts/test_script.py'
adding 'accelerate/test_utils/scripts/test_sync.py'
adding 'accelerate/test_utils/scripts/external_deps/__init__.py'
adding 'accelerate/test_utils/scripts/external_deps/test_checkpointing.py'
adding 'accelerate/test_utils/scripts/external_deps/test_ds_multiple_model.py'
adding 'accelerate/test_utils/scripts/external_deps/test_metrics.py'
adding 'accelerate/test_utils/scripts/external_deps/test_peak_memory_usage.py'
adding 'accelerate/test_utils/scripts/external_deps/test_performance.py'
adding 'accelerate/test_utils/scripts/external_deps/test_pippy.py'
adding 'accelerate/test_utils/scripts/external_deps/test_zero3_integration.py'
adding 'accelerate/utils/__init__.py'
adding 'accelerate/utils/ao.py'
adding 'accelerate/utils/bnb.py'
adding 'accelerate/utils/constants.py'
adding 'accelerate/utils/dataclasses.py'
adding 'accelerate/utils/deepspeed.py'
adding 'accelerate/utils/environment.py'
adding 'accelerate/utils/fsdp_utils.py'
adding 'accelerate/utils/imports.py'
adding 'accelerate/utils/launch.py'
adding 'accelerate/utils/megatron_lm.py'
adding 'accelerate/utils/memory.py'
adding 'accelerate/utils/modeling.py'
adding 'accelerate/utils/offload.py'
adding 'accelerate/utils/operations.py'
adding 'accelerate/utils/other.py'
adding 'accelerate/utils/random.py'
adding 'accelerate/utils/rich.py'
adding 'accelerate/utils/torch_xla.py'
adding 'accelerate/utils/tqdm.py'
adding 'accelerate/utils/transformer_engine.py'
adding 'accelerate/utils/versions.py'
adding 'accelerate-1.8.1.dist-info/licenses/LICENSE'
adding 'accelerate-1.8.1.dist-info/METADATA'
adding 'accelerate-1.8.1.dist-info/WHEEL'
adding 'accelerate-1.8.1.dist-info/entry_points.txt'
adding 'accelerate-1.8.1.dist-info/top_level.txt'
adding 'accelerate-1.8.1.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
[1m[92mSuccessfully built [4maccelerate-1.8.1-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for accelerate-1.8.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed accelerate-1.8.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-python3.13-accelerate-1.8.1.drv-0/ in /nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1...
patching script interpreter paths in /nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1
stripping (with command strip and flags -S) in  /nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/lib /nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/bin
checking for references to /private/tmp/nix-build-python3.13-accelerate-1.8.1.drv-0/ in /nix/store/ychbnpzik8c71l49cm09ivvds40x0n7j-python3.13-accelerate-1.8.1-dist...
patching script interpreter paths in /nix/store/ychbnpzik8c71l49cm09ivvds40x0n7j-python3.13-accelerate-1.8.1-dist
Rewriting #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3.13 to #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4
wrapping `/nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/bin/accelerate'...
Rewriting #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3.13 to #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4
wrapping `/nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/bin/accelerate-merge-weights'...
Rewriting #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3.13 to #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4
wrapping `/nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/bin/accelerate-launch'...
Rewriting #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3.13 to #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4
wrapping `/nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/bin/accelerate-estimate-memory'...
Rewriting #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3.13 to #!/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4
wrapping `/nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/bin/accelerate-config'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: accelerate
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/test_cpu.py --ignore-glob=tests/test_grad_sync.py --ignore-glob=tests/test_metrics.py --ignore-glob=tests/test_scheduler.py -k not\ \(FeatureExamplesTests\)\ and\ not\ \(test_infer_auto_device_map_on_t0pp\)\ and\ not\ \(test_explicit_dtypes\)\ and\ not\ \(test_gated\)\ and\ not\ \(test_invalid_model_name\)\ and\ not\ \(test_invalid_model_name_transformers\)\ and\ not\ \(test_no_metadata\)\ and\ not\ \(test_no_split_modules\)\ and\ not\ \(test_remote_code\)\ and\ not\ \(test_transformers_model\)\ and\ not\ \(test_extract_model_keep_torch_compile\)\ and\ not\ \(test_extract_model_remove_torch_compile\)\ and\ not\ \(test_regions_are_compiled\)\ and\ not\ \(test_free_memory_dereferences_prepared_components\)\ and\ not\ \(test_patch_environment_key_exists\)\ and\ not\ \(test_can_unwrap_distributed_compiled_model_keep_torch_compile\)\ and\ not\ \(test_can_unwrap_distributed_compiled_model_remove_torch_compile\)\ and\ not\ \(test_convert_to_fp32\)\ and\ not\ \(test_send_to_device_compiles\)\ and\ not\ \(test_dynamo_extract_model\)\ and\ not\ \(test_accelerate_test\)\ and\ not\ \(test_init_trackers\)\ and\ not\ \(test_init_trackers\)\ and\ not\ \(test_log\)\ and\ not\ \(test_log_with_tensor\)\ and\ not\ \(test_accelerated_optimizer_step_was_skipped\)\ and\ not\ \(test_auto_wrap_policy\)\ and\ not\ \(test_autocast_kwargs\)\ and\ not\ \(test_automatic_loading\)\ and\ not\ \(test_backward_prefetch\)\ and\ not\ \(test_can_resume_training\)\ and\ not\ \(test_can_resume_training_checkpoints_relative_path\)\ and\ not\ \(test_can_resume_training_with_folder\)\ and\ not\ \(test_can_unwrap_model_fp16\)\ and\ not\ \(test_checkpoint_deletion\)\ and\ not\ \(test_cpu_offload\)\ and\ not\ \(test_cpu_ram_efficient_loading\)\ and\ not\ \(test_grad_scaler_kwargs\)\ and\ not\ \(test_invalid_registration\)\ and\ not\ \(test_map_location\)\ and\ not\ \(test_mixed_precision\)\ and\ not\ \(test_mixed_precision_buffer_autocast_override\)\ and\ not\ \(test_project_dir\)\ and\ not\ \(test_project_dir_with_config\)\ and\ not\ \(test_sharding_strategy\)\ and\ not\ \(test_state_dict_type\)\ and\ not\ \(test_with_save_limit\)\ and\ not\ \(test_with_scheduler\) tests
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.13.4, pytest-8.3.5, pluggy-1.6.0
rootdir: /private/tmp/nix-build-python3.13-accelerate-1.8.1.drv-0/source
configfile: pyproject.toml
plugins: hypothesis-6.131.17
[1mcollecting ... [0m[1m
collecting 0 items                                                             [0m[1m
collecting 258 items                                                           [0m[1m
collected 443 items / 96 deselected / 347 selected                             [0m

tests/deepspeed/test_deepspeed.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m            [  7%][0m
tests/deepspeed/test_deepspeed_gradient_accumulation.py [33ms[0m[33ms[0m[33ms[0m[33m              [  8%][0m
tests/deepspeed/test_deepspeed_multiple_model.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m                  [ 10%][0m
tests/fsdp/test_fsdp.py [33ms[0m[33ms[0m[33ms[0m[33m                                              [ 11%][0m
tests/test_accelerator.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33m [ 24%]
[0m[32m.[0m[32m.[0m[33ms[0m[33m                                                                      [ 25%][0m
tests/test_big_modeling.py [33ms[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[33ms[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[33m                 [ 33%][0m
tests/test_cli.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                           [ 41%][0m
tests/test_compile.py [31mF[0m[33ms[0m[31m                                                 [ 42%][0m
tests/test_data_loader.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m                  [ 50%][0m
tests/test_examples.py [32m.[0m[32m.[0m[31m                                                [ 51%][0m
tests/test_fp8.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m                                                 [ 53%][0m
tests/test_hooks.py [32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                        [ 56%][0m
tests/test_imports.py [33ms[0m[33ms[0m[33ms[0m[31m                                                [ 57%][0m
tests/test_kwargs_handlers.py [33ms[0m[33ms[0m[32m.[0m[33ms[0m[32m.[0m[31m                                      [ 59%][0m
tests/test_launch.py [32m.[0m[31m                                                   [ 59%][0m
tests/test_load_checkpoint_and_dispatch_with_broadcast.py [33ms[0m[33ms[0m[33ms[0m[31m            [ 60%][0m
tests/test_memory_utils.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                       [ 62%][0m
tests/test_modeling_utils.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m       [ 72%][0m
tests/test_multigpu.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m                                            [ 74%][0m
tests/test_offload.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                               [ 75%][0m
tests/test_optimizer.py [33ms[0m[31m                                                [ 76%][0m
tests/test_quantization.py [32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m                   [ 83%][0m
tests/test_sagemaker.py [32m.[0m[31m                                                [ 84%][0m
tests/test_tpu.py [33ms[0m[31m                                                      [ 84%][0m
tests/test_tracking.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[33ms[0m[31m                                        [ 87%][0m
tests/test_utils.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m          [ 99%][0m
tests/tp/test_tp.py [33ms[0m[31m                                                    [100%][0m

=================================== FAILURES ===================================
[31m[1m________ RegionalCompilationTester.test_regional_compilation_cold_start ________[0m

self = <tests.test_compile.RegionalCompilationTester testMethod=test_regional_compilation_cold_start>

    @require_non_cpu
    @require_huggingface_suite
    def test_regional_compilation_cold_start(self):
        model, input_ids = self._get_model_and_inputs()
    
        regional_compilation_model = compile_regions(model, backend=backend)
        regional_compilation_cold_start = (
            Timer(stmt=COMPILE_STMT, globals={"model": regional_compilation_model, "input_ids": input_ids})
>           .timeit(COMPILE_ITERS)
            .median
        )

[1m[31mtests/test_compile.py[0m:92: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/benchmark/utils/timer.py[0m:278: in timeit
    self._timeit(number=max(int(number // 100), 2))
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/benchmark/utils/timer.py[0m:268: in _timeit
    return max(self._timer.timeit(number), 1e-9)
[1m[31m/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/timeit.py[0m:180: in timeit
    timing = self.inner(it, self.timer)
[1m[31m<timeit-src>[0m:6: in inner
    ???
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py[0m:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py[0m:1762: in _call_impl
    return forward_call(*args, **kwargs)
[1m[31m/nix/store/n7mchx2icwmm17wwfjzc4giixlbpdg82-python3.13-transformers-4.52.4/lib/python3.13/site-packages/transformers/models/gpt2/modeling_gpt2.py[0m:1210: in forward
    transformer_outputs = self.transformer(
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py[0m:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py[0m:1762: in _call_impl
    return forward_call(*args, **kwargs)
[1m[31m/nix/store/n7mchx2icwmm17wwfjzc4giixlbpdg82-python3.13-transformers-4.52.4/lib/python3.13/site-packages/transformers/models/gpt2/modeling_gpt2.py[0m:939: in forward
    outputs = block(
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py[0m:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py[0m:1762: in _call_impl
    return forward_call(*args, **kwargs)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_dynamo/eval_frame.py[0m:663: in _fn
    raise e.remove_dynamo_frames() from None  # see TORCHDYNAMO_VERBOSE=1
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py[0m:760: in _compile_fx_inner
    raise InductorError(e, currentframe()).with_traceback(
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py[0m:745: in _compile_fx_inner
    mb_compiled_graph = fx_codegen_and_compile(
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py[0m:1295: in fx_codegen_and_compile
    return scheme.codegen_and_compile(gm, example_inputs, inputs_to_check, graph_kwargs)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py[0m:1197: in codegen_and_compile
    compiled_fn = graph.compile_to_module().call
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py[0m:2083: in compile_to_module
    return self._compile_to_module()
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py[0m:2091: in _compile_to_module
    self.codegen_with_cpp_wrapper() if self.cpp_wrapper else self.codegen()
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py[0m:2002: in codegen
    self.scheduler.codegen()
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py[0m:4135: in codegen
    else self._codegen(self.nodes)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py[0m:4264: in _codegen
    self.get_backend(device).codegen_node(node)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py[0m:1320: in codegen_node
    return self.codegen_node_schedule(
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py[0m:1361: in codegen_node_schedule
    self.codegen_node_schedule_with_kernel(node_schedule, kernel)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py[0m:1461: in codegen_node_schedule_with_kernel
    node.codegen(index_vars)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py[0m:1202: in codegen
    self._body(*index_vars)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py[0m:407: in __call__
    result = self.root_block()
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py[0m:476: in __call__
    return InterpreterShim(graph, submodules).run(V.get_ops_handler())
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py[0m:60: in run
    return super().run(*args, **kwargs)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py[0m:171: in run
    self.env[node] = self.run_node(node)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py[0m:56: in run_node
    return super().run_node(n)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py[0m:240: in run_node
    return getattr(self, n.op)(n.target, args, kwargs)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py[0m:344: in call_method
    return getattr(self_obj, target)(*args_tail, **kwargs)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/sizevars.py[0m:913: in load
    return self._inner.load(name, self._simplify(index))
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/common.py[0m:2457: in load
    out = self.kernel.load(name, index)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py[0m:406: in load
    index = self.prepare_indexing(index)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py[0m:815: in prepare_indexing
    return self.codegen_indexing(simp_index)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py[0m:843: in codegen_indexing
    self.range_tree_nodes[sym].codegen()  # type: ignore[index]
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py[0m:296: in _codegen
    V.kernel.codegen_iteration_ranges_entry(self)
[1m[31m/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py[0m:550: in codegen_iteration_ranges_entry
    if not entry.is_reduction or not self.multistage_reduction:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = s1 > 1024

    def __bool__(self) -> bool:
>       raise TypeError(
            LazyExceptionMessage(
                lambda: f"cannot determine truth value of Relational: {self}"
            )
        )
[1m[31mE       torch._inductor.exc.InductorError: TypeError: cannot determine truth value of Relational: s1 > 1024[0m
[1m[31mE       [0m
[1m[31mE       Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"[0m

[1m[31m/nix/store/nd290d9gpvpar6zf5ndc05w4l97c692l-python3.13-sympy-1.14.0/lib/python3.13/site-packages/sympy/core/relational.py[0m:519: InductorError
----------------------------- Captured stderr call -----------------------------
W0628 19:18:40.072000 7297 torch/_inductor/utils.py:1250] [1/0] Not enough SMs to use max_autotune_gemm mode
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0] Error in codegen for ComputedBuffer(name='buf10', layout=FixedLayout('mps:0', torch.float32, size=[s0, 12, s1, 1], stride=[12*s1, s1, 1, 1]), data=Reduction(
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   'mps',
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   torch.float32,
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   def inner_fn(index, rindex):
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       i0, i1, i2, _ = index
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       r0_0 = rindex
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp0 = ops.load(buf9, r0_0 + i1 * s1**2 + i2 * s1 + 12 * i0 * s1**2)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp1 = ops.index_expr(r0_0, torch.int64)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp2 = ops.index_expr(i2, torch.int64)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp3 = tmp1 - tmp2
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp4 = ops.constant(0, torch.int64)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp5 = tmp3 <= tmp4
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp6 = ops.constant(True, torch.bool)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp7 = ops.logical_and(tmp5, tmp6)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp8 = ops.constant(0.0, torch.float32)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp9 = ops.constant(-inf, torch.float32)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp10 = ops.where(tmp7, tmp8, tmp9)
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       tmp11 = tmp0 + tmp10
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]       return tmp11
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   ,
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   ranges=[s0, 12, s1, 1],
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   reduction_ranges=[s1],
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   reduction_type=max,
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   origin_node=amax,
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0]   origins=OrderedSet([amax, add_134, where, full_default_2, ful...
C0628 19:18:40.393000 7297 torch/_inductor/scheduler.py:1204] [1/0] ))
[33m=============================== warnings summary ===============================[0m
../../../../nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/lib/python3.13/site-packages/accelerate/test_utils/testing.py:589
../../../../nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/lib/python3.13/site-packages/accelerate/test_utils/testing.py:589
  /nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/lib/python3.13/site-packages/accelerate/test_utils/testing.py:589: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    return pytest.mark.order(1)(test_case)

tests/test_compile.py::RegionalCompilationTester::test_regional_compilation_cold_start
  /nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py:721: UserWarning: torch.compile for Metal is an early protoype and might not work as expected. For details see https://github.com/pytorch/pytorch/issues/150121
    _warn_prototype()

tests/test_utils.py::UtilsTester::test_honor_type
  /nix/store/zhh0w89xfbw4nncpix792vn2arcir0gw-python3.13-accelerate-1.8.1/lib/python3.13/site-packages/accelerate/utils/operations.py:126: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return func(data, *args, **kwargs)

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nested/__init__.py:250: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /tmp/nix-build-python3.13-torch-2.7.1.drv-0/pytorch/aten/src/ATen/NestedTensorImpl.cpp:182.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/test_compile.py::[1mRegionalCompilationTester::test_regional_compilation_cold_start[0m - torch._inductor.exc.InductorError: TypeError: cannot determine truth value of Relational: s1 > 1024

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
[31m==== [31m[1m1 failed[0m, [32m190 passed[0m, [33m156 skipped[0m, [33m96 deselected[0m, [33m5 warnings[0m[31m in 19.32s[0m[31m ====[0m

```
