From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_h2o:_2.3.0.20250417_=E2=86=92_2.3.0.20250421?=
Date: Mon, 21 Apr 2025 07:04:29 +0000
Message-ID: <400477.c2817799674@nixpkgs.nixlore.dev>
In-Reply-To: <400477@nixpkgs.nixlore.dev>
References: <400477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400477#issuecomment-2817799674
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
h2o-be7c5800
$ git rev-parse HEAD
8ad3b827dca9e1195065bfc625f2d955cb914fc8
$ uname -srvm
Linux 6.12.23 #1-NixOS SMP PREEMPT_DYNAMIC Thu Apr 10 12:39:41 UTC 2025 x86_64
$ nix-build -A nixosTests.h2o
/nix/store/1qb7vfz23d5hhclcjashws9pyl3x7pjx-vm-test-run-h2o-basic
/nix/store/43ba8922rhvjr99xkzwgyq9krngz4bqs-vm-test-run-h2o-mruby
/nix/store/a73bix9lxswzygd0ayki91q11jylhwy0-vm-test-run-h2o-tls-recommendations
$ nix-build -A nixosTests.movim.ejabberd-h2o
/nix/store/9mmrg7x14d5h1glxr2qcfm854zv9pr4f-vm-test-run-movim-ejabberd-h2o
```
