From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faiss: 1.7.4 -> 1.8.0
Date: Fri, 26 Jul 2024 21:21:17 +0000
Message-ID: <330191.c2253523836@nixpkgs.nixlore.dev>
In-Reply-To: <330191@nixpkgs.nixlore.dev>
References: <330191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330191#issuecomment-2253523836
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebasing this commit onto the latest master should at least get rid of the whisper-ctranslate2 failures now that https://github.com/NixOS/nixpkgs/pull/328732 is merged.

nixpkgs-review does the rebasing

EDIT: 

Now it's:

```
botorch>   - linear-operator not installed
error: builder for '/nix/store/yd151s0bpqiqai98vyki6h5n6skn2a40-python3.12-botorch-0.11.1.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for botorch-0.11.1-py3-none-any.whl
       >   - multipledispatch not installed
       >   - scipy not installed
       >   - mpmath not installed
       >   - torch not installed
       >   - pyro-ppl not installed
       >   - gpytorch not installed
       >   - linear-operator not installed
```
