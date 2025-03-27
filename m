From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/h2o: disable OCSP stapling in tests
Date: Thu, 27 Mar 2025 15:34:55 +0000
Message-ID: <393760.c2758496416@nixpkgs.nixlore.dev>
In-Reply-To: <393760@nixpkgs.nixlore.dev>
References: <393760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393760#issuecomment-2758496416
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
h2o-disable-ocsp-stapling-in-tests
$ uname -srvm
Linux 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
$ nix-build -A nixosTests.h2o
/nix/store/1waqd93y5ksx7s5f435w9w54n4c6396q-vm-test-run-h2o-basic
/nix/store/iqdlj41vdrfd1924kqzdrz3sqmw0hp7d-vm-test-run-h2o-mruby
/nix/store/qg40f4h0chllq0alh1612fphgwf3iyrr-vm-test-run-h2o-tls-recommendations
```
