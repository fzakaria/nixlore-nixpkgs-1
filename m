From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui missing additional dependencies
Date: Sun, 12 Apr 2026 21:35:19 +0000
Message-ID: <361550.c4232792508@nixpkgs.nixlore.dev>
In-Reply-To: <361550@nixpkgs.nixlore.dev>
References: <361550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361550#issuecomment-4232792508
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates or workarounds on this? I tried running text-to-speech locally with "transformers" and "TTS model" "cmu_us_awb_arctic-wav-arctic_a0001" (copying the names of https://huggingface.co/datasets/Matthijs/cmu-arctic-xvectors, but get an error
```
File "/nix/store/la8ip2dp3y02kx768rm9x8xbd93d4wrq-open-webui-0.8.12/lib/python3.13/site-packages/open_webui/routers/audio.py", line 530, in speech
open-webui[582836]:     load_speech_pipeline(request)
open-webui[582836]:     ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
open-webui[582836]:   File "/nix/store/la8ip2dp3y02kx768rm9x8xbd93d4wrq-open-webui-0.8.12/lib/python3.13/site-packages/open_webui/routers/audio.py", line 306, in load_speech_pipeline
open-webui[582836]:     from datasets import load_dataset
open-webui[582836]: ModuleNotFoundError: No module named 'datasets'
```

edit: i will test just adding the "datasets" package to open-webui's dependencies.
