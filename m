From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Feb 2025 12:32:00 +0000
Message-ID: <379768.c2650685593@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#issuecomment-2650685593
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: Looks correct to me.

Here is the same list of errors, but without the stack traces, one line per eval error.
```
in job ‘cudaPackages_12_3.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘cudaPackages_11_5.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘cudaPackages_12_2.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘truecrack-cuda.x86_64-linux’:                   error: Failed to evaluate truecrack-3.6: «broken»: is marked as broken
in job ‘cudaPackages_11_8.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘python3Packages.bpycv.x86_64-linux’:            error: fn-0.4.3 not supported for interpreter python3.12
in job ‘cudaPackages_11_0.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘cudaPackages_12_0.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘cudaPackages_11_1.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘colmap.x86_64-linux’:                           error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘tts.x86_64-linux’:                              error: Failed to evaluate python3.12-torch-2.5.1: «unfree»: has an unfree license (‘bsd3 issl unfreeRedistributable’)
in job ‘cudaPackages_11_6.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘cudaPackages_11_2.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘cudaPackages_11.cuda-samples.x86_64-linux’:     error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘cudaPackages_12_1.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘python3Packages.mxnet.x86_64-linux’:            error: Failed to evaluate mxnet-1.9.1: «broken»: is marked as broken
in job ‘cudaPackages_11_3.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘cudaPackages_11_4.cuda-samples.x86_64-linux’:   error: Failed to evaluate freeimage-unstable-2021-11-01: «insecure»: is marked as insecure
in job ‘pixinsight.x86_64-linux’:                       error: Failed to evaluate pixinsight-1.8.9-3-20240625: «unfree»: has an unfree license (‘unfree’)
in job ‘python3Packages.pymc.x86_64-linux’:             error: Failed to evaluate python3.12-pytensor-2.26.4: «broken»: is marked as broken
in job ‘python3Packages.boxx.x86_64-linux’:             error: fn-0.4.3 not supported for interpreter python3.12
```

As mentioned previously, I'll probably work on the remaining errors in separate PRs.
