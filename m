From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.14.0 -> 1.14.1
Date: Mon, 13 May 2024 23:03:39 +0000
Message-ID: <297488.c2108947590@nixpkgs.nixlore.dev>
In-Reply-To: <297488@nixpkgs.nixlore.dev>
References: <297488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297488#issuecomment-2108947590
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297488` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- katagoTensorRT

  1 package failed to build:

- katagoWithCuda

  2 packages built:

- katago
- katagoCPU

`katagoWithCuda` cmake error log, same error exists on master:
```
error: #error -- unsupported GNU version! gcc versions later than 12 are
  not supported! The nvcc flag '-allow-unsupported-compiler' can be used to
  override this version check; however, using an unsupported host compiler
  may cause compilation failure or incorrect run time execution.  Use at your
  own risk.
```
LGTM, follow-up fix much welcome :)
