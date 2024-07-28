From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: ensure wrapper works with llvm
Date: Sun, 28 Jul 2024 00:24:28 +0000
Message-ID: <330305.c2254292976@nixpkgs.nixlore.dev>
In-Reply-To: <330305@nixpkgs.nixlore.dev>
References: <330305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330305#issuecomment-2254292976
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something with cross-compilation:
```
make-binary-wrapper-test-cross> sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
make-binary-wrapper-test-cross> sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
make-binary-wrapper-test-cross> sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
make-binary-wrapper-test-cross> sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
make-binary-wrapper-test-cross> sourcing setup hook '/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh'
make-binary-wrapper-test-cross> sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
make-binary-wrapper-test-cross> expected aarch64, got Advanced Micro Devices X86-64
```
