From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Thu, 27 Mar 2025 16:42:05 +0000
Message-ID: <388953.c2758704159@nixpkgs.nixlore.dev>
In-Reply-To: <388953@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#issuecomment-2758704159
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
h2o-module-quic
$ uname -srvm
Linux 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
$ nix-build -A nixosTests.h2o
/nix/store/1q92x8gc1zy1m71i1n0xnmpd7wxdchmm-vm-test-run-h2o-basic
/nix/store/7m6b2wlvi7dfdd6nia7j35rfdz9j4dwm-vm-test-run-h2o-mruby
/nix/store/ivdrfx5fi335svknl4i2m3czhvs567v3-vm-test-run-h2o-tls-recommendations
```
