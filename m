From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: 2025.4.0 -> 2025.6.0
Date: Sun, 01 Jun 2025 16:34:58 +0000
Message-ID: <412864.r2885815496@nixpkgs.nixlore.dev>
In-Reply-To: <412864@nixpkgs.nixlore.dev>
References: <412864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412864#pullrequestreview-2885815496
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally, seems to work fine.

There are some extra warnings/error printed, but by searching for them in upstream's issue tracker I think they are not related to this update:
```
Expression 'ret' failed in 'src/hostapi/alsa/pa_linux_alsa.c', line: 1742
Expression 'AlsaOpen( &alsaApi->baseHostApiRep, params, streamDir, &self->pcm )' failed in 'src/hostapi/alsa/pa_linux_alsa.c', line: 1909
Expression 'PaAlsaStreamComponent_Initialize( &self->capture, alsaApi, inParams, StreamDirection_In, NULL != callback )' failed in 'src/hostapi/alsa/pa_linux_alsa.c', line: 2173
Expression 'PaAlsaStream_Initialize( stream, alsaHostApi, inputParameters, outputParameters, sampleRate, framesPerBuffer, callback, streamFlags, userData )' failed in 'src/hostapi/alsa/pa_linux_alsa.c', line: 2842
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412864`
Commit: `39d87d475c4a77e7b0e0113efaa0df8c56f73c77`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ultrastardx

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
