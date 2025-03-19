From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Wed, 19 Mar 2025 16:26:20 +0000
Message-ID: <388953.c2737293099@nixpkgs.nixlore.dev>
In-Reply-To: <388953@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#issuecomment-2737293099
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result
Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
Command: `nixpkgs-review pr 388953`
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools
```console
$ git branch --show-current
h2o-module-quic
$ uname -srvm
Linux 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
$ nix-build -A nixosTests.h2o --builders ""
/nix/store/fj55c1011arlgxp1xxa1hmx9gi98wn88-vm-test-run-h2o-basic
/nix/store/7g6iv9a3v1cdgcvrhxlk3f5p9x9wwikp-vm-test-run-h2o-mruby
/nix/store/fsd9mab3pym32qh2sjwabmj4syrzy985-vm-test-run-h2o-tls-recommendations
```
