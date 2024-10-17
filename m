From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.3.30 -> 0.3.32
Date: Thu, 17 Oct 2024 12:25:30 +0000
Message-ID: <347030.c2419401739@nixpkgs.nixlore.dev>
In-Reply-To: <347030@nixpkgs.nixlore.dev>
References: <347030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347030#issuecomment-2419401739
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/s0gz47w7xd67akq3vwrbfv0r0hziqlzq-python3.12-faster-whisper-1.0.3.drv' failed with exit code 1;
last 25 log lines:
> adding 'faster_whisper/feature_extractor.py'
> adding 'faster_whisper/tokenizer.py'
> adding 'faster_whisper/transcribe.py'
> adding 'faster_whisper/utils.py'
> adding 'faster_whisper/vad.py'
> adding 'faster_whisper/version.py'
> adding 'faster_whisper/assets/__init__.py'
> adding 'faster_whisper/assets/silero_vad.onnx'
> adding 'faster_whisper-1.0.3.dist-info/LICENSE'
> adding 'faster_whisper-1.0.3.dist-info/METADATA'
> adding 'faster_whisper-1.0.3.dist-info/WHEEL'
> adding 'faster_whisper-1.0.3.dist-info/top_level.txt'
> adding 'faster_whisper-1.0.3.dist-info/RECORD'
> removing build/bdist.linux-x86_64/wheel
> Successfully built faster_whisper-1.0.3-py3-none-any.whl
> Finished creating a wheel...
> /build/source/dist /build/source
> Unpacking to: unpacked/faster_whisper-1.0.3...OK
> Repacking wheel as ./faster_whisper-1.0.3-py3-none-any.whl...OK
> /build/source
> Finished executing pypaBuildPhase
> Running phase: pythonRuntimeDepsCheckHook
> Executing pythonRuntimeDepsCheck
> Checking runtime dependencies for faster_whisper-1.0.3-py3-none-any.whl
>   - av<13,>=11.0 not satisfied by version 13.0.0
For full logs, run 'nix log /nix/store/s0gz47w7xd67akq3vwrbfv0r0hziqlzq-python3.12-faster-whisper-1.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/xwmqdi4ykpc4d3j0svsgi3c4206qrmwh-open-webui-0.3.32.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vdmily14shzac8rd6cfx1h7pi8kra4dz-unit-open-webui.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4w1pkxnrg1hgdfv7izganlkfb24a9a86-system-units.drv' failed to build
```
