From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: allow passing diskSize...
Date: Wed, 04 Jun 2025 12:49:37 +0000
Message-ID: <349624.c2939919829@nixpkgs.nixlore.dev>
In-Reply-To: <349624@nixpkgs.nixlore.dev>
References: <349624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349624#issuecomment-2939919829
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 349624`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15441117131

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- limine.passthru.tests.uefi

---

Error logs: `x86_64-linux`

limine.passthru.tests.uefi
<pre>machine # [   23.243997]  x64_sys_call+0x14b4/0x14c0
machine # [   23.245934]  do_syscall_64+0xb7/0x210
machine # [   23.247762]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
machine # [   23.250242] RIP: 0033:0x7f0e02997fed
machine # [   23.252017] Code: 45 31 c0 45 31 d2 45 31 db c3 0f 1f 00 f3 0f 1e fa 48 8b 35 15 2e 11 00 ba e7 00 00 00 eb 07 66 0f 1f 44 00 00 f4 89 d0 0f 05 <48> 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e
machine # [   23.261069] RSP: 002b:00007ffdd90e1b78 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
machine # [   23.263923] RAX: ffffffffffffffda RBX: 0000000039dcf2a0 RCX: 00007f0e02997fed
machine # [   23.266618] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
machine # [   23.270125] RBP: 0000000000000004 R08: 00007ffdd90e1b80 R09: 0000000000000004
machine # [   23.272812] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000004
machine # [   23.275546] R13: 00007ffdd90e1f60 R14: 0000000000000000 R15: 00000000004fc168
machine # [   23.278381]  </TASK>
machine # [   23.279767] Kernel Offset: 0x31e00000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
machine # [   23.300939] Rebooting in 1 seconds..
timeout reached; test terminating...
kill machine (pid 9)
!!! Test "Machine boots correctly" failed with error: "[Errno 9] Bad file descriptor"
cleanup
kill machine (pid 9)
Terminated</pre>
