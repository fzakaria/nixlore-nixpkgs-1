From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver: add luaPackages.psl
Date: Fri, 19 Apr 2024 07:23:14 +0000
Message-ID: <305154.r2010706903@nixpkgs.nixlore.dev>
In-Reply-To: <305154@nixpkgs.nixlore.dev>
References: <305154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305154#pullrequestreview-2010706903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't build for me
```
$ nix build -f. luajitPackages.psl

       > Error: Could not find header file for PSL
       >   No file libpsl.h in /nix/store/3gc64ag4cav0y40pk5zd75cs58q25a9l-wrap-lua-hook/include
       >   No file libpsl.h in /nix/store/h523pxxyypw7bk977kirhdzjjv52gzcs-luajit-2.1.1693350652/include
       >   No file libpsl.h in /nix/store/xfc3kaxwvya9i0589b8gn9cnr2h6ah2p-libpsl-0.21.5-bin/include
       > You may have to install PSL in your system and/or pass PSL_DIR or PSL_INCDIR to the luarocks command.
       > Example: luarocks install psl PSL_DIR=/usr/local
```
