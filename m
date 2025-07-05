From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optuna: 4.2.1 -> 4.3.0
Date: Sat, 05 Jul 2025 22:54:48 +0000
Message-ID: <404558.c3040372479@nixpkgs.nixlore.dev>
In-Reply-To: <404558@nixpkgs.nixlore.dev>
References: <404558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404558#issuecomment-3040372479
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404558`
Commit: `3716329d6b196b2020f2541079ba392763b52ed1`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- tts
- tts.dist

  :x: 22 packages failed to build:

- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist

  :white_check_mark: 38 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- exo
- exo.dist
- pianotrans
- pianotrans.dist
- pitivi
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- supergee
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.optuna
<pre>  /build/source/optuna/visualization/matplotlib/_param_importances.py:111: UserWarning: No artists with labels found to put in legend.  Note that artists whose label start with an underscore are ignored when legend() is called with no argument.
    ax.legend(loc="best")

tests/storages_tests/test_heartbeat.py::test_fail_stale_trials_with_race_condition
tests/storages_tests/test_heartbeat.py::test_fail_stale_trials_with_race_condition
  /nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=946) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/visualization_tests/test_visualizations.py::test_visualizations_with_single_objectives[objective_single_dynamic_with_categorical-plot_contour0]
  /build/source/optuna/visualization/_contour.py:193: UserWarning: Contour plot will not be displayed because `x1` and `x2` cannot co-exist in `trial.params`.
    warnings.warn(

tests/visualization_tests/test_visualizations.py::test_visualizations_with_single_objectives[objective_single_dynamic_with_categorical-plot_contour0]
  /build/source/optuna/visualization/_contour.py:193: UserWarning: Contour plot will not be displayed because `x2` and `x1` cannot co-exist in `trial.params`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/storages_tests/test_storages.py::test_get_trial_param_and_get_trial_params[grpc_rdb] - optuna.exceptions.DuplicatedStudyError
==== 1 failed, 4918 passed, 119 skipped, 358 warnings in 275.24s (0:04:35) =====</pre>
