From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Tue, 01 Apr 2025 21:23:15 +0000
Message-ID: <390431.c2770718274@nixpkgs.nixlore.dev>
In-Reply-To: <390431@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#issuecomment-2770718274
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  is it possible if I can have the error message(s)?

@kernelwernel absolutely!
```
In file included from /tmp/nix-build-vmaware-2.1.1.drv-0/source/src/cli.cpp:48:
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:196:9: warning: 'LINUX' macro redefined [-Wmacro-redefined]
  196 | #define LINUX 0
      |         ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/cli.cpp:32:13: note: previous definition is here
   32 |     #define LINUX 1
      |             ^
In file included from /tmp/nix-build-vmaware-2.1.1.drv-0/source/src/cli.cpp:48:
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:776:13: error: use of undeclared identifier '__cpuid_count'
  776 |             __cpuid_count(a_leaf, c_leaf, a, b, c, d);
      |             ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:797:13: error: use of undeclared identifier '__cpuid_count'
  797 |             __cpuid_count(a_leaf, c_leaf, x[0], x[1], x[2], x[3]);
      |             ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:1635:27: warning: unused variable 'GB' [-Wunused-variable]
 1635 |             constexpr u64 GB = (static_cast<u64>(1024) * 1024 * 1024);  // Size of 1 GB in bytes
      |                           ^~
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:8192:13: error: use of undeclared identifier '__cpuid'
 8192 |             __cpuid(0, eax, ebx, ecx, edx);
      |             ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:8216:13: error: unknown type name 'thread_affinity_policy_data_t'
 8216 |             thread_affinity_policy_data_t policy = { 1 };
      |             ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:8218:17: error: use of undeclared identifier 'THREAD_AFFINITY_POLICY'
 8218 |                 THREAD_AFFINITY_POLICY,
      |                 ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:8219:18: error: use of undeclared identifier 'thread_policy_t'
 8219 |                 (thread_policy_t)&policy, 1);
      |                  ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:8228:17: error: use of undeclared identifier '__cpuid'
 8228 |                 __cpuid(0, eax, ebx, ecx, edx);
      |                 ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:8239:9: error: use of undeclared identifier 'sched_setscheduler'
 8239 |         sched_setscheduler(0, SCHED_FIFO, &param);
      |         ^
/tmp/nix-build-vmaware-2.1.1.drv-0/source/src/vmaware.hpp:8251:13: error: use of undeclared identifier '__cpuid'
 8251 |             __cpuid(0, eax, ebx, ecx, edx);
      |             ^
2 warnings and 9 errors generated.
ninja: build stopped: subcommand failed.
```
