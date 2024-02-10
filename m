From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Add pipewire support
Date: Sat, 10 Feb 2024 08:57:27 +0000
Message-ID: <283572.c1936941829@nixpkgs.nixlore.dev>
In-Reply-To: <283572@nixpkgs.nixlore.dev>
References: <283572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283572#issuecomment-1936941829
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have this problem? (Might be related to #267408)

```sh
❯ ./result/bin/appimage-run ~/Téléchargements/Immersed-x86_64.AppImage
Immersed-x86_64.AppImage installed in /home/bbigras/.cache/appimage-run/331f149d5e1f65279b8fd6a1eb9d19aac2ff10826933a8e5f2d6265c96622690
ps: error while loading shared libraries: libgpg-error.so.0: cannot open shared object file: No such file or directory
```
