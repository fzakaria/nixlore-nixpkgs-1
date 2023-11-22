From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.1.3 -> 8.2.0
Date: Wed, 22 Nov 2023 03:16:18 +0000
Message-ID: <267666.c1822024481@nixpkgs.nixlore.dev>
In-Reply-To: <267666@nixpkgs.nixlore.dev>
References: <267666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267666#issuecomment-1822024481
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, apologies! An example of me not having enough coffee before posting.

Summary here: 
```
Summary of Failures:

355/834 qemu:qtest+qtest-aarch64 / qtest-aarch64/readconfig-test                  TIMEOUT         1500.02s   killed by signal 15 SIGTERM
356/834 qemu:qtest+qtest-alpha / qtest-alpha/readconfig-test                      TIMEOUT         1500.01s   killed by signal 15 SIGTERM
365/834 qemu:qtest+qtest-arm / qtest-arm/readconfig-test                          TIMEOUT         1500.01s   killed by signal 15 SIGTERM
372/834 qemu:qtest+qtest-avr / qtest-avr/readconfig-test                          TIMEOUT         1500.02s   killed by signal 15 SIGTERM
381/834 qemu:qtest+qtest-cris / qtest-cris/readconfig-test                        TIMEOUT         1500.01s   killed by signal 15 SIGTERM
389/834 qemu:qtest+qtest-hppa / qtest-hppa/readconfig-test                        TIMEOUT         1500.01s   killed by signal 15 SIGTERM
421/834 qemu:qtest+qtest-i386 / qtest-i386/readconfig-test                        TIMEOUT         1500.02s   killed by signal 15 SIGTERM
433/834 qemu:qtest+qtest-loongarch64 / qtest-loongarch64/readconfig-test          TIMEOUT         1500.02s   killed by signal 15 SIGTERM
440/834 qemu:qtest+qtest-m68k / qtest-m68k/readconfig-test                        TIMEOUT         1500.02s   killed by signal 15 SIGTERM
446/834 qemu:qtest+qtest-microblaze / qtest-microblaze/readconfig-test            TIMEOUT         1500.02s   killed by signal 15 SIGTERM
447/834 qemu:qtest+qtest-microblazeel / qtest-microblazeel/readconfig-test        TIMEOUT         1500.02s   killed by signal 15 SIGTERM
460/834 qemu:qtest+qtest-mips / qtest-mips/readconfig-test                        TIMEOUT         1500.02s   killed by signal 15 SIGTERM
476/834 qemu:qtest+qtest-mips64 / qtest-mips64/readconfig-test                    TIMEOUT         1500.03s   killed by signal 15 SIGTERM
496/834 qemu:qtest+qtest-mips64el / qtest-mips64el/readconfig-test                TIMEOUT         1500.02s   killed by signal 15 SIGTERM
503/834 qemu:qtest+qtest-mipsel / qtest-mipsel/readconfig-test                    TIMEOUT         1500.02s   killed by signal 15 SIGTERM
517/834 qemu:qtest+qtest-nios2 / qtest-nios2/readconfig-test                      TIMEOUT         1500.02s   killed by signal 15 SIGTERM
526/834 qemu:qtest+qtest-or1k / qtest-or1k/readconfig-test                        TIMEOUT         1500.02s   killed by signal 15 SIGTERM
533/834 qemu:qtest+qtest-ppc / qtest-ppc/readconfig-test                          TIMEOUT         1500.02s   killed by signal 15 SIGTERM
544/834 qemu:qtest+qtest-ppc64 / qtest-ppc64/readconfig-test                      TIMEOUT         1500.02s   killed by signal 15 SIGTERM
546/834 qemu:qtest+qtest-riscv32 / qtest-riscv32/readconfig-test                  TIMEOUT         1500.02s   killed by signal 15 SIGTERM
561/834 qemu:qtest+qtest-riscv64 / qtest-riscv64/readconfig-test                  TIMEOUT         1500.01s   killed by signal 15 SIGTERM
579/834 qemu:qtest+qtest-rx / qtest-rx/readconfig-test                            TIMEOUT         1500.02s   killed by signal 15 SIGTERM
613/834 qemu:qtest+qtest-s390x / qtest-s390x/readconfig-test                      TIMEOUT         1500.02s   killed by signal 15 SIGTERM
624/834 qemu:qtest+qtest-sh4 / qtest-sh4/readconfig-test                          TIMEOUT         1500.02s   killed by signal 15 SIGTERM
828/834 qemu:qtest+qtest-sh4eb / qtest-sh4eb/readconfig-test                      TIMEOUT         1500.02s   killed by signal 15 SIGTERM
829/834 qemu:qtest+qtest-sparc / qtest-sparc/readconfig-test                      TIMEOUT         1500.02s   killed by signal 15 SIGTERM
830/834 qemu:qtest+qtest-sparc64 / qtest-sparc64/readconfig-test                  TIMEOUT         1500.02s   killed by signal 15 SIGTERM
831/834 qemu:qtest+qtest-tricore / qtest-tricore/readconfig-test                  TIMEOUT         1500.02s   killed by signal 15 SIGTERM
832/834 qemu:qtest+qtest-x86_64 / qtest-x86_64/readconfig-test                    TIMEOUT         1500.01s   killed by signal 15 SIGTERM
833/834 qemu:qtest+qtest-xtensa / qtest-xtensa/readconfig-test                    TIMEOUT         1500.02s   killed by signal 15 SIGTERM
834/834 qemu:qtest+qtest-xtensaeb / qtest-xtensaeb/readconfig-test                TIMEOUT         1500.03s   killed by signal 15 SIGTERM

Ok:                 683 
Expected Fail:      0   
Fail:               0   
Unexpected Pass:    0   
Skipped:            120 
Timeout:            31  
```
