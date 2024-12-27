From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Fri, 27 Dec 2024 00:11:09 +0000
Message-ID: <351002.c2563184408@nixpkgs.nixlore.dev>
In-Reply-To: <351002@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#issuecomment-2563184408
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, vm.swappiness set to 150 might not work on kernels before 5.8, there should be a condition to check which kernel is used, 5.4 is still supported until 2026.

https://kernelnewbies.org/Linux_5.8#Better_behavior_in_memory_thrashing_situations
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=c843966c556d7370bb32e7319a6d164cb8c70ae2
