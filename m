From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Thu, 27 Mar 2025 12:03:06 +0000
Message-ID: <388953.c2757794433@nixpkgs.nixlore.dev>
In-Reply-To: <388953@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#issuecomment-2757794433
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to deal with merge conflict from #391834. Hopefully the tests don’t timeout like they did before.

```console
$ git branch --show-current
h2o-module-quic
$ uname -srvm
Linux 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
$ nix-build -A nixosTests.h2o
/nix/store/p7i7rpyibnmvlzazg96a88a0ni1nhvdg-vm-test-run-h2o-basic
/nix/store/iqdlj41vdrfd1924kqzdrz3sqmw0hp7d-vm-test-run-h2o-mruby
/nix/store/jg6ii89yfnpniz2b5028lmy8zjvzaspa-vm-test-run-h2o-tls-recommendations
```
