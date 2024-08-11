From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.14.1 -> 1.15.3
Date: Sun, 11 Aug 2024 22:37:17 +0000
Message-ID: <333318.c2282911547@nixpkgs.nixlore.dev>
In-Reply-To: <333318@nixpkgs.nixlore.dev>
References: <333318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333318#issuecomment-2282911547
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333318` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- katagoTensorRT

  1 package failed to build:

- katagoWithCuda

  2 packages built:

- katago
- katagoCPU

Error is:
```
  /nix/store/sivx7lk3c3pirp851g8rkgaqf0khx87f-cuda-merged-12.2/include/crt/host_config.h:143:2:
  error: #error -- unsupported GNU version! gcc versions later than 12 are
  not supported! The nvcc flag '-allow-unsupported-compiler' can be used to
  override this version check; however, using an unsupported host compiler
  may cause compilation failure or incorrect run time execution.  Use at your
  own risk.
```
The same issue is present on master
