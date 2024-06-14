From: "supercoolspy" <supercoolspy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: 5.1.5 -> 5.1.7
Date: Fri, 14 Jun 2024 08:05:19 +0000
Message-ID: <319723.c2167480955@nixpkgs.nixlore.dev>
In-Reply-To: <319723@nixpkgs.nixlore.dev>
References: <319723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319723#issuecomment-2167480955
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319723` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- telegram-desktop

---
```console
error: hash mismatch in fixed-output derivation '/nix/store/qbky4dsqdz168sigkk563v6n20pb1mdh-source.drv':
         specified: sha256-C5Q7+UjN18WK92bbZ+/9pC5UVsD/XZQQRDtPCCNCLTw=
            got:    sha256-dlPt87SKP17v9QFiRZSSUtSLVGTGbeo05G/p05l2zVc=
```
