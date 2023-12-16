From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Sat, 16 Dec 2023 07:40:08 +0000
Message-ID: <271483.c1858751453@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1858751453
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the same `src/tcmalloc.cc:278] Attempt to free invalid pointer 0x9e37af0` crash, and I do use wayland but I use AMD.

> This bug is not only affecting NixOS. You can work around the crash by adding pkgsi686Linux.gperftools to systemPackages and then use this launch option within Steam: `LD_PRELOAD=$LD_PRELOAD:/run/current-system/sw/lib/libtcmalloc_minimal.so %command%`

this works perfectly tho!
