From: "ErinaInit" <ErinaInit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Imhex run failure.
Date: Mon, 06 May 2024 10:54:59 +0000
Message-ID: <309532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309532
X-GitHub-Login: ErinaInit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Imhex failed to start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p imhex --run imhex

Shows the following errors:
```
[18:50:54] [INFO]  [main | Main]               Welcome to ImHex 1.33.2!
[18:50:54] [INFO]  [main | Main]               Compiled using commit Unknown@Unknown
[18:50:54] [INFO]  [main | Main]               Running on Linux 6.6.29 #1-NixOS SMP PREEMPT_DYNAMIC Sat Apr 27 15:11:44 UTC 2024 (x86_64)
[18:50:54] [INFO]  [main | Main]               Native scaling set to: 1.0
[18:50:54] [FATAL] [main | Main]               ImHex crashed during initial setup!
Error: Received signal 'SIGSEGV' (11)
[18:50:54] [FATAL] [main | Main]                 imhex(_ZN3hex10stacktrace13getStackTraceEv+0x5a) [0x433dda]
[18:50:54] [FATAL] [main | Main]                 imhex(_ZN3hex5crash11handleCrashERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE+0x2c) [0x42669c]
[18:50:54] [FATAL] [main | Main]                 imhex() [0x426d41]
[18:50:54] [FATAL] [main | Main]                 imhex() [0x426fe4]
[18:50:54] [FATAL] [main | Main]                 /nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libc.so.6(+0x3ff30) [0x7f8e89eb0f30]
[18:50:54] [INFO]  [main | Main]               Exit task 'Saving settings' finished successfully
[18:50:54] [INFO]  [main | Main]               Exit task 'Prepare exit' finished successfully
[18:50:54] [INFO]  [main | Main]               Exit task 'Unloading plugins' finished successfully
[18:50:54] [INFO]  [main | Main]               Exit task 'Deleting old files' finished successfully
```

### Expected behavior
Imhex start up normally.

### Additional Context
Adding -v, --verbose doesn't give more information. I don't know how to either.

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 24.05 (Uakari), 24.05.20240502.63c3a29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/p69bcs7ma6ijj8v9xsrg3nq3nn8ryn95-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309532
