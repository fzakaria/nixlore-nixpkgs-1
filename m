From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux kernel updates 2025-03-23
Date: Sun, 23 Mar 2025 01:13:39 +0000
Message-ID: <392238.c2745952411@nixpkgs.nixlore.dev>
In-Reply-To: <392238@nixpkgs.nixlore.dev>
References: <392238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392238#issuecomment-2745952411
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good except for linux_rt_5_10 not building. Too tired now, can check tomorrow:


```
FAILED unresolved symbol filp_close
make[1]: *** [/build/linux-5.10.234/Makefile:1207: vmlinux] Error 255
make: *** [../Makefile:192: __sub-make] Error 2
```
