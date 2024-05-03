From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852au: 70bdde2 -> 5894bc6
Date: Fri, 03 May 2024 08:29:14 +0000
Message-ID: <308613.c2092549282@nixpkgs.nixlore.dev>
In-Reply-To: <308613@nixpkgs.nixlore.dev>
References: <308613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308613#issuecomment-2092549282
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ nixpkgs-review pr 308613
...

7 packages failed to build:
linuxKernel.packages.linux_4_19.rtl8852au
linuxKernel.packages.linux_4_19_hardened.rtl8852au
linuxKernel.packages.linux_5_10_hardened.rtl8852au 
linuxKernel.packages.linux_5_15_hardened.rtl8852au
linuxKernel.packages.linux_5_4_hardened.rtl8852au
linuxKernel.packages.linux_6_1_hardened.rtl8852au 
linuxKernel.packages.linux_hardened.rtl8852au

12 packages built:
linuxKernel.packages.linux_5_10.rtl8852au
linuxKernel.packages.linux_5_15.rtl8852au 
linuxKernel.packages.linux_5_4.rtl8852au 
linuxKernel.packages.linux_6_1.rtl8852au 
linuxKernel.packages.linux_6_6.rtl8852au 
linuxKernel.packages.linux_6_8.rtl8852au 
linuxKernel.packages.linux_latest_libre.rtl8852au 
linuxKernel.packages.linux_libre.rtl8852au 
linuxKernel.packages.linux_lqx.rtl8852au 
linuxKernel.packages.linux_xanmod.rtl8852au 
linuxKernel.packages.linux_xanmod_latest.rtl8852au 
linuxKernel.packages.linux_zen.rtl8852au
```
