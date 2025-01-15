From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: 2.10.0 -> 2.12.0
Date: Wed, 15 Jan 2025 09:13:05 +0000
Message-ID: <373685.c2592057920@nixpkgs.nixlore.dev>
In-Reply-To: <373685@nixpkgs.nixlore.dev>
References: <373685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373685#issuecomment-2592057920
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looked fine but none of the ATF targets I tried to build, build. The error message common across them is `-x` is not a recognized option by `as`.

```
       > as: unrecognized option '-x'                                                                                                                                     
       > make: *** [Makefile:1523: /build/source/build/sun50i_a64/release/libc/setjmp.o] Error 1
       For full logs, run 'nix log /nix/store/9v961hsc2m3nyzmsafp4kpqv5rz1aa9d-arm-trusted-firmware-sun50i_a64-2.12.0.drv'.
```
