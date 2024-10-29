From: "obsoleszenz" <obsoleszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rt_latest
Date: Tue, 29 Oct 2024 02:16:44 +0000
Message-ID: <351387.c2443026514@nixpkgs.nixlore.dev>
In-Reply-To: <351387@nixpkgs.nixlore.dev>
References: <351387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351387#issuecomment-2443026514
X-GitHub-Login: obsoleszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here:
```
patching file kernel/trace/trace.c
patching file kernel/trace/trace_output.c
patching file localversion-rt
patching file net/core/dev.c
patching file net/core/skbuff.c
applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch
patching file net/bridge/br_private.h
Hunk #1 succeeded at 51 with fuzz 2 (offset 12 lines).
applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch
patching file security/keys/request_key.c
Hunk #1 succeeded at 117 (offset 3 lines).
applying patch /nix/store/6nns7vkb92g73ry8pkppf65xg7vl160k-export-rt-sched-migrate.patch
patching file kernel/sched/core.c
Hunk #1 succeeded at 2441 (offset 629 lines).
Hunk #2 succeeded at 2476 (offset 633 lines).
applying patch /nix/store/9kcpsj3kbx249nd7bz8lg0kyqv0y4h9c-?id=306ed1728e8438caed30332e1ab46b28c25fe3d8
patching file net/netfilter/xt_NFLOG.c
Hunk #1 FAILED at 79.
1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_NFLOG.c.rej
patching file net/netfilter/xt_TRACE.c
Hunk #1 FAILED at 49.
1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_TRACE.c.rej
patching file net/netfilter/xt_mark.c
Hunk #1 FAILED at 62.
1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_mark.c.rej
```
