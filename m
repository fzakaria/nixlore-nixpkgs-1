From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bochs: rely on upstream defaults for experimental options
Date: Thu, 29 May 2025 16:25:39 +0000
Message-ID: <412120.c2919929095@nixpkgs.nixlore.dev>
In-Reply-To: <412120@nixpkgs.nixlore.dev>
References: <412120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412120#issuecomment-2919929095
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412120`

Logs: https://github.com/PatrickDaG/nixpkgs-review-gha/actions/runs/15328009450

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- bochs

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- bochs

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bochs

---

Error logs: `x86_64-darwin`

bochs
<pre>clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE decoder/fetchdecode64.cc -o decoder/fetchdecode64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE logical64.cc -o logical64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE mult64.cc -o mult64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE shift64.cc -o shift64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE bit64.cc -o bit64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE stack64.cc -o stack64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE bmi64.cc -o bmi64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE cmpccxadd32.cc -o cmpccxadd32.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE cmpccxadd64.cc -o cmpccxadd64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE vapic.cc -o vapic.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/8fix3pzc7k1zw20kmqgl8jg4mj0j33hq-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE uintr.cc -o uintr.o
rm -f  libcpu.a
ar rv libcpu.a init.o cpu.o event.o icache.o decoder/fetchdecode32.o decoder/fetchdecode_opmap_0f38.o decoder/fetchdecode_opmap_0f3a.o decoder/fetchdecode_opmap_avx.o decoder/fetchdecode_opmap_xop.o decoder/fetchdecode_opmap_evex.o access.o access2.o shift16.o logical16.o ctrl_xfer32.o ctrl_xfer16.o mmx.o 3dnow.o 3dnow_rcp.o fpu_emu.o sse.o sse_move.o sse_pfp.o sse_rcp.o sse_string.o xsave.o aes.o gf2.o sha.o sha512.o sm3.o sm4.o svm.o vmx.o vmcs.o vmexit.o vmfunc.o soft_int.o apic.o bcd.o mult16.o tasking.o shift32.o shift8.o arith8.o stack.o stack16.o protect_ctrl.o mult8.o load.o data_xfer8.o vm8086.o logical8.o logical32.o arith16.o segment_ctrl.o data_xfer16.o data_xfer32.o exception.o cpuid.o proc_ctrl.o mwait.o crregs.o cet.o msr.o smm.o flag_ctrl_pro.o stack32.o debugstuff.o flag_ctrl.o mult32.o arith32.o jmp_far.o call_far.o ret_far.o iret.o ctrl_xfer_pro.o segment_ctrl_pro.o io.o crc32.o bit.o bit16.o bit32.o bmi32.o string.o faststring.o paging.o rdrand.o rao.o wide_int.o decoder/disasm.o arith64.o ctrl_xfer64.o data_xfer64.o decoder/fetchdecode64.o logical64.o mult64.o shift64.o bit64.o stack64.o bmi64.o cmpccxadd32.o cmpccxadd64.o vapic.o uintr.o
ar: warning: creating libcpu.a
ranlib libcpu.a
ranlib: file: libcpu.a(cet.o) has no symbols
ranlib: file: libcpu.a(uintr.o) has no symbols
make[1]: Leaving directory '/private/tmp/nix-build-bochs-3.0.drv-0/bochs-3.0/cpu'
echo done
done</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bochs

---

Error logs: `aarch64-darwin`

bochs
<pre>clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE ctrl_xfer64.cc -o ctrl_xfer64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE data_xfer64.cc -o data_xfer64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE decoder/fetchdecode64.cc -o decoder/fetchdecode64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE logical64.cc -o logical64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE mult64.cc -o mult64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE shift64.cc -o shift64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE bit64.cc -o bit64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE stack64.cc -o stack64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE bmi64.cc -o bmi64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE cmpccxadd32.cc -o cmpccxadd32.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE cmpccxadd64.cc -o cmpccxadd64.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE vapic.cc -o vapic.o
clang++ -c -I.. -I./.. -I../instrument/stubs -I./../instrument/stubs -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -fpascal-strings -fno-common -Wno-four-char-constants -Wno-unknown-pragmas -Dmacintosh -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -I/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/rnpjwqr194pkdavggh457n8g879n2hyg-sdl2-compat-2.32.56-dev/include/SDL2 -D_THREAD_SAFE uintr.cc -o uintr.o
rm -f  libcpu.a
ar rv libcpu.a init.o cpu.o event.o icache.o decoder/fetchdecode32.o decoder/fetchdecode_opmap_0f38.o decoder/fetchdecode_opmap_0f3a.o decoder/fetchdecode_opmap_avx.o decoder/fetchdecode_opmap_xop.o decoder/fetchdecode_opmap_evex.o access.o access2.o shift16.o logical16.o ctrl_xfer32.o ctrl_xfer16.o mmx.o 3dnow.o 3dnow_rcp.o fpu_emu.o sse.o sse_move.o sse_pfp.o sse_rcp.o sse_string.o xsave.o aes.o gf2.o sha.o sha512.o sm3.o sm4.o svm.o vmx.o vmcs.o vmexit.o vmfunc.o soft_int.o apic.o bcd.o mult16.o tasking.o shift32.o shift8.o arith8.o stack.o stack16.o protect_ctrl.o mult8.o load.o data_xfer8.o vm8086.o logical8.o logical32.o arith16.o segment_ctrl.o data_xfer16.o data_xfer32.o exception.o cpuid.o proc_ctrl.o mwait.o crregs.o cet.o msr.o smm.o flag_ctrl_pro.o stack32.o debugstuff.o flag_ctrl.o mult32.o arith32.o jmp_far.o call_far.o ret_far.o iret.o ctrl_xfer_pro.o segment_ctrl_pro.o io.o crc32.o bit.o bit16.o bit32.o bmi32.o string.o faststring.o paging.o rdrand.o rao.o wide_int.o decoder/disasm.o arith64.o ctrl_xfer64.o data_xfer64.o decoder/fetchdecode64.o logical64.o mult64.o shift64.o bit64.o stack64.o bmi64.o cmpccxadd32.o cmpccxadd64.o vapic.o uintr.o
ar: warning: creating libcpu.a
ranlib libcpu.a
make[1]: Leaving directory '/private/tmp/nix-build-bochs-3.0.drv-0/bochs-3.0/cpu'
echo done
done</pre>
