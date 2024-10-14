From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet: october 2024 releases
Date: Mon, 14 Oct 2024 19:43:48 +0000
Message-ID: <348077.c2412076949@nixpkgs.nixlore.dev>
In-Reply-To: <348077@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077#issuecomment-2412076949
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`eventstore` has built on the 2nd attempt, seems to be some flakiness on their tests.

`whisper-ctranslate2` fail seems to be unrelated to this:
```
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

```
