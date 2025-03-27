From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/h2o:_disable_OCSP_stapling_w/_Let?= =?utf-8?q?=E2=80=99s_Encrypt_(support_sunset)?=
Date: Thu, 27 Mar 2025 16:11:53 +0000
Message-ID: <393765.c2758610384@nixpkgs.nixlore.dev>
In-Reply-To: <393765@nixpkgs.nixlore.dev>
References: <393765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393765#issuecomment-2758610384
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
h2o-disable-ocsp-stapling-with-acme
$ uname -srvm
Linux 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
$ nix-build -A nixosTests.h2o
/nix/store/akmybrf85x0cn6mnlfqy216lj169cwxm-vm-test-run-h2o-basic
/nix/store/iqdlj41vdrfd1924kqzdrz3sqmw0hp7d-vm-test-run-h2o-mruby
/nix/store/sjw1rrbsgdqqkda3v336gpsz15bajs8p-vm-test-run-h2o-tls-recommendations
```
