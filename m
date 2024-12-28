From: "fondfinnel" <fondfinnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.patool
Date: Sat, 28 Dec 2024 16:57:53 +0000
Message-ID: <367772.c2564380004@nixpkgs.nixlore.dev>
In-Reply-To: <367772@nixpkgs.nixlore.dev>
References: <367772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367772#issuecomment-2564380004
X-GitHub-Login: fondfinnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here as it's a dependency for Bottles. 

Output of fastfetch:
```
   ,::::c::ccccccc:::::::;;;.    n0ll@NateNix
 .;::::::cccc:lcccccc:c:c::;:'   Date  2024-12-28
'::::;;:cclc:llolcccccccccc::c,  Uptime  2 hours, 29 mins
::::;,:clll:ccccccccccclclccc:c. ------------
:c:;;,::cc:;:::::cc:cccccccclcl; OS  NixOS 25.05.20241209.a73246e (Warbler) x86_64
c:;,,,:::c;;:oxxxc:::::cc:::ccl: Kernel  Linux 6.6.63
;;';;'::::,:,c:;ldlc::::cl:::;c; Packages  21 (flatpak)
;;:Kk:;::;;Ox00KN0Kdcol:c:xo:'c' WM  Hyprland (Wayland)
;,,xOl,::;;xNXKNNNNNKNKkd0.,..,' Terminal  kitty 0.37.0
,''.;:.;:;;:KNNNNNNNNNKO0O...'.. Shell  fish
'.'.. ..;;;:dKNNNNNNNNNNX,...'.  ------------
........';;;c0NNNNkkNNNNl:0kd:,. CPU  AMD Ryzen 9 3900X (24) @ 5.26 GHz
.'',,..:kd:::ckNNNXN0d:...'lOKXN GPU  NVIDIA GeForce RTX 3060 Lite Hash Rate [Discrete]
.'.kXKx00KOdl::;cc;.......'..,.' Memory  10.74 GiB / 62.72 GiB (17%)
llok0NMMWNKOodo:,.......'''   .. Disk (/)  1.22 TiB / 1.79 TiB (68%) - ext4
WWMMKoKMMWXl',o,ooxdc..'''.    .
```
