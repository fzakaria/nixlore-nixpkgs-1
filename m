From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8168: 8.053.00 -> 8.055.00
Date: Sun, 29 Jun 2025 14:09:58 +0000
Message-ID: <361629.c3016734298@nixpkgs.nixlore.dev>
In-Reply-To: <361629@nixpkgs.nixlore.dev>
References: <361629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361629#issuecomment-3016734298
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361629`
Commit: `9f1b57d841bb3bcf2a49374d848ebb1fdcb42535`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- linuxKernel.packages.linux_5_10.r8168
- linuxPackages_5_10_hardened.r8168 (linuxKernel.packages.linux_5_10_hardened.r8168)
- linuxKernel.packages.linux_5_4.r8168
- linuxPackages-libre.r8168 (linuxKernel.packages.linux_libre.r8168)

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_15.r8168
- linuxPackages_5_15_hardened.r8168 (linuxKernel.packages.linux_5_15_hardened.r8168)
- linuxKernel.packages.linux_6_1.r8168
- linuxPackages.r8168 (linuxKernel.packages.linux_6_12.r8168)
- linuxPackages_hardened.r8168 (linuxPackages_6_12_hardened.r8168)
- linuxPackages_6_1_hardened.r8168 (linuxKernel.packages.linux_6_1_hardened.r8168)
- linuxKernel.packages.linux_6_6.r8168
- linuxPackages_6_6_hardened.r8168 (linuxKernel.packages.linux_6_6_hardened.r8168)
- linuxPackages_xanmod.r8168 (linuxKernel.packages.linux_xanmod.r8168)

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.r8168
- linuxPackages_5_10_hardened.r8168 (linuxKernel.packages.linux_5_10_hardened.r8168)
- linuxKernel.packages.linux_5_4.r8168

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_15.r8168
- linuxPackages_5_15_hardened.r8168 (linuxKernel.packages.linux_5_15_hardened.r8168)
- linuxKernel.packages.linux_6_1.r8168
- linuxPackages.r8168 (linuxKernel.packages.linux_6_12.r8168)
- linuxPackages_hardened.r8168 (linuxPackages_6_12_hardened.r8168)
- linuxPackages_6_1_hardened.r8168 (linuxKernel.packages.linux_6_1_hardened.r8168)
- linuxKernel.packages.linux_6_6.r8168
- linuxPackages_6_6_hardened.r8168 (linuxKernel.packages.linux_6_6_hardened.r8168)
- linuxPackages-libre.r8168 (linuxKernel.packages.linux_libre.r8168)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.r8168
<pre>mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/source/scripts/Makefile.build:44: /nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src/Makefile: No such file or directory
make[2]: *** No rule to make target '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src/Makefile'.  Stop.
make[1]: *** [/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/source/Makefile:1851: /nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build/src] Error 2
make: *** [/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/source/Makefile:192: __sub-make] Error 2
make: Leaving directory '/nix/store/y206vnff57rdpg75hcvb57pmr7ylbni9-linux-5.10.239-dev/lib/modules/5.10.239/build'</pre>

linuxPackages_5_10_hardened.r8168
<pre>mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/scripts/Makefile.build:44: /nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src/Makefile: No such file or directory
make[2]: *** No rule to make target '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src/Makefile'.  Stop.
make[1]: *** [/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:1852: /nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src] Error 2
make: *** [/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:192: __sub-make] Error 2
make: Leaving directory '/nix/store/nagrh274h70n6mq10si51pxnp36m27r0-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build'</pre>

linuxKernel.packages.linux_5_4.r8168
<pre>mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
mkdir: cannot create directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src': Permission denied
/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source/scripts/Makefile.build:42: /nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src/Makefile: No such file or directory
make[2]: *** No rule to make target '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src/Makefile'.  Stop.
make[1]: *** [/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source/Makefile:1770: /nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build/src] Error 2
make: *** [/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source/Makefile:186: sub-make] Error 2
make: Leaving directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/build'</pre>

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.r8168
<pre>mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
mkdir: cannot create directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src': Permission denied
/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/source/scripts/Makefile.build:44: /nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src/Makefile: No such file or directory
make[2]: *** No rule to make target '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src/Makefile'.  Stop.
make[1]: *** [/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/source/Makefile:1851: /nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build/src] Error 2
make: *** [/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/source/Makefile:192: __sub-make] Error 2
make: Leaving directory '/nix/store/imlr6rby40iwk98pkrxxgpdv3fxyiwd6-linux-5.10.239-dev/lib/modules/5.10.239/build'</pre>

linuxPackages_5_10_hardened.r8168
<pre>mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
mkdir: cannot create directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src': Permission denied
/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/scripts/Makefile.build:44: /nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src/Makefile: No such file or directory
make[2]: *** No rule to make target '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src/Makefile'.  Stop.
make[1]: *** [/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:1852: /nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build/src] Error 2
make: *** [/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:192: __sub-make] Error 2
make: Leaving directory '/nix/store/h8728czy327qj0fpxb6pcsgbcjcqgrqa-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build'</pre>
