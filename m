From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imhex crashes
Date: Fri, 26 Jul 2024 17:56:12 +0000
Message-ID: <330231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330231
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Imhex on unstable and nixos-24.05 crashes.

### Steps To Reproduce

`nix run 'nixpkgs#imhex'`

### Additional context

Output from the above command:
```
[18:49:47] [INFO]  [main | Main]               Welcome to ImHex 1.33.2!
[18:49:47] [INFO]  [main | Main]               Compiled using commit Unknown@Unknown
[18:49:47] [INFO]  [main | Main]               Running on Linux 6.6.41 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jul 18 11:21:27 UTC 2024 (x86_64)
[18:49:47] [INFO]  [main | Main]               Native scaling set to: 1.0
[18:49:47] [FATAL] [main | Main]               ImHex crashed during initial setup!
Error: Received signal 'SIGSEGV' (11)
[18:49:47] [FATAL] [main | Main]                 /nix/store/4q9n3x2hwmfd30pm02h57wwqwwr00kf5-imhex-1.33.2/bin/imhex(_ZN3hex10stacktrace13getStackTraceEv+0x5a) [0x43421a]
[18:49:47] [FATAL] [main | Main]                 /nix/store/4q9n3x2hwmfd30pm02h57wwqwwr00kf5-imhex-1.33.2/bin/imhex(_ZN3hex5crash11handleCrashERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE+0x2c) [0x4267cc]
[18:49:47] [FATAL] [main | Main]                 /nix/store/4q9n3x2hwmfd30pm02h57wwqwwr00kf5-imhex-1.33.2/bin/imhex() [0x426e71]
[18:49:47] [FATAL] [main | Main]                 /nix/store/4q9n3x2hwmfd30pm02h57wwqwwr00kf5-imhex-1.33.2/bin/imhex() [0x427114]
[18:49:47] [FATAL] [main | Main]                 /nix/store/m71p7f0nymb19yn1dascklyya2i96jfw-glibc-2.39-52/lib/libc.so.6(+0x405c0) [0x7f89a05bc5c0]
[18:49:47] [INFO]  [main | Main]               Exit task 'Saving settings' finished successfully
[18:49:47] [INFO]  [main | Main]               Exit task 'Prepare exit' finished successfully
[18:49:47] [INFO]  [main | Main]               Exit task 'Unloading plugins' finished successfully
[18:49:47] [INFO]  [main | Main]               Exit task 'Deleting old files' finished successfully
```

### Notify maintainers

@kashw2 @cafkafk

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.3164.63d37ccd2d17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(nix): `""`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-hardware, nixos-unstable, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330231
