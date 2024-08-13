From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2024-07-11 -> 0-unstable-2024-08-12
Date: Tue, 13 Aug 2024 03:36:11 +0000
Message-ID: <334149.c2285278627@nixpkgs.nixlore.dev>
In-Reply-To: <334149@nixpkgs.nixlore.dev>
References: <334149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334149#issuecomment-2285278627
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine but doesn't seem to load any pages:

```
VERIFICATION FAILED: m_default_font at /build/source/Ladybird/FontPlugin.cpp:45
/nix/store/yk44cnbs3gpa5hpaxml3gbw2jjr04knh-ladybird-0-unstable-2024-08-12/libexec/../lib/liblagom-ak.so.0(ak_verification_failed+0x83) [0x7fd510845633]
/nix/store/yk44cnbs3gpa5hpaxml3gbw2jjr04knh-ladybird-0-unstable-2024-08-12/libexec/WebContent() [0x50a0b8]
/nix/store/yk44cnbs3gpa5hpaxml3gbw2jjr04knh-ladybird-0-unstable-2024-08-12/libexec/WebContent() [0x43c96c]
/nix/store/yk44cnbs3gpa5hpaxml3gbw2jjr04knh-ladybird-0-unstable-2024-08-12/libexec/WebContent(main+0xf2) [0x42bc32]
/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libc.so.6(+0x2a14e) [0x7fd51023314e]
/nix/store/0wydilnf1c9vznywsvxqnaing4wraaxp-glibc-2.39-52/lib/libc.so.6(__libc_start_main+0x89) [0x7fd510233209]
/nix/store/yk44cnbs3gpa5hpaxml3gbw2jjr04knh-ladybird-0-unstable-2024-08-12/libexec/WebContent() [0x42bd65]

```
