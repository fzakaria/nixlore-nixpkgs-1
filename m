From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ctranslate2: respect cudaSupport
Date: Sat, 01 Aug 2026 00:28:40 +0000
Message-ID: <398840.c5148589464@nixpkgs.nixlore.dev>
In-Reply-To: <398840@nixpkgs.nixlore.dev>
References: <398840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398840#issuecomment-5148589464
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398840`
Commit: `7183f3587813e34fb8827e50316bee18a8df189c`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- lacus
- python313Packages.lacuscore
- python314Packages.lacuscore

  :white_check_mark: 37 packages built:

- adscan
- alpaca
- convertx
- ctranslate2
- frigate
- hns
- libretranslate
- markitdown
- markitdown-mcp
- newelle
- open-webui
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.ctranslate2
- python313Packages.faster-whisper
- python313Packages.libretranslate
- python313Packages.markitdown
- python313Packages.pypasser
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python313Packages.translatehtml
- python313Packages.whisperx
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.ctranslate2
- python314Packages.faster-whisper
- python314Packages.libretranslate
- python314Packages.markitdown
- python314Packages.pypasser
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.translatehtml
- python314Packages.whisperx
- tests.home-assistant-components.tami4
- whisper-ctranslate2
- whisperx
- wyoming-faster-whisper

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- adscan
- lacus
- python313Packages.lacuscore
- python314Packages.lacuscore
- python314Packages.whisperx
- tests.home-assistant-components.tami4

  :white_check_mark: 34 packages built:

- alpaca
- convertx
- ctranslate2
- frigate
- hns
- libretranslate
- markitdown
- markitdown-mcp
- newelle
- open-webui
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.ctranslate2
- python313Packages.faster-whisper
- python313Packages.libretranslate
- python313Packages.markitdown
- python313Packages.pypasser
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python313Packages.translatehtml
- python313Packages.whisperx
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.ctranslate2
- python314Packages.faster-whisper
- python314Packages.libretranslate
- python314Packages.markitdown
- python314Packages.pypasser
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.translatehtml
- whisper-ctranslate2
- whisperx
- wyoming-faster-whisper

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- lacus
- python313Packages.lacuscore
- python314Packages.lacuscore

  :white_check_mark: 29 packages built:

- ctranslate2
- hns
- libretranslate
- markitdown
- markitdown-mcp
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.ctranslate2
- python313Packages.faster-whisper
- python313Packages.libretranslate
- python313Packages.markitdown
- python313Packages.pypasser
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python313Packages.translatehtml
- python313Packages.whisperx
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.ctranslate2
- python314Packages.faster-whisper
- python314Packages.libretranslate
- python314Packages.markitdown
- python314Packages.pypasser
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.translatehtml
- python314Packages.whisperx
- whisper-ctranslate2
- whisperx

---

python314Packages.whisperx
<pre>adding &#x27;whisperx/vads/silero.py&#x27;
adding &#x27;whisperx/vads/vad.py&#x27;
adding &#x27;whisperx-3.8.6.dist-info/licenses/LICENSE&#x27;
adding &#x27;whisperx-3.8.6.dist-info/METADATA&#x27;
adding &#x27;whisperx-3.8.6.dist-info/WHEEL&#x27;
adding &#x27;whisperx-3.8.6.dist-info/entry_points.txt&#x27;
adding &#x27;whisperx-3.8.6.dist-info/top_level.txt&#x27;
adding &#x27;whisperx-3.8.6.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built whisperx-3.8.6-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/whisperx-3.8.6...OK
Repacking wheel as ./whisperx-3.8.6-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for whisperx-3.8.6-py3-none-any.whl
  - omegaconf not installed</pre>

tests.home-assistant-components.tami4
<pre>Running phase: fixupPhase
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/tami4 -vvv
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:35: in &lt;module&gt;
    import freezegun
E   ModuleNotFoundError: No module named &#x27;freezegun&#x27;</pre>
