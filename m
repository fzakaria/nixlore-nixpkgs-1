From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-llvm-cov: 0.6.2 -> 0.6.5
Date: Fri, 26 Jan 2024 23:14:08 +0000
Message-ID: <283533.c1912815481@nixpkgs.nixlore.dev>
In-Reply-To: <283533@nixpkgs.nixlore.dev>
References: <283533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283533#issuecomment-1912815481
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong hash?

```console
$ nix shell 'github:matthiasbeyer/nixpkgs?ref=update-cargo-llvm-cov#cargo-llvm-cov' -c cargo llvm-cov
error: hash mismatch in fixed-output derivation '/nix/store/g9cbsypjjrallb1dsbm4naif3613r998-source.drv':
         specified: sha256-yXei86rj62il2kVdboOwfV6xW0q35H2CN4mHteNQzi4=
            got:    sha256-HPm++vsvyeeLkJfyjHPqmxfHv2/jque6B/4JXqTZ1UE=
```
