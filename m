From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: wait for open ports in tests, use runTest
Date: Fri, 21 Mar 2025 15:27:44 +0000
Message-ID: <391834.c2743721501@nixpkgs.nixlore.dev>
In-Reply-To: <391834@nixpkgs.nixlore.dev>
References: <391834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391834#issuecomment-2743721501
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
h2o-test-open-port
$ uname -srvm
Linux 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
$ nix-build -A nixosTests.h2o
/nix/store/s5ww4r2dnajjzydgjvvf7skccwxq6hxz-vm-test-run-h2o-basic
/nix/store/8yrrvmk3ykwac5ri78bj0k29y2a283sm-vm-test-run-h2o-mruby
/nix/store/xazkqrnr7q9hnxs19l4mcj709v1rnb2h-vm-test-run-h2o-tls-recommendations
```
