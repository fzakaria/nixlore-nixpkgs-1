From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: svelte-language-server
Date: Tue, 28 May 2024 06:30:34 +0000
Message-ID: <315134.c2134441846@nixpkgs.nixlore.dev>
In-Reply-To: <315134@nixpkgs.nixlore.dev>
References: <315134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315134#issuecomment-2134441846
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
->> curl https://cache.nixos.org/67sgw1jgshmkq1848irrhn45490izz0x.narinfo
StorePath: /nix/store/67sgw1jgshmkq1848irrhn45490izz0x-svelte-language-server-0.16.9
URL: nar/0d09p6h6jzh63m5ris18ndnxs5bcrf3lks45s6ap80ijnbffi259.nar.xz
Compression: xz
FileHash: sha256:0d09p6h6jzh63m5ris18ndnxs5bcrf3lks45s6ap80ijnbffi259
FileSize: 6390940
NarHash: sha256:1yw2pqjcj28a4jrcrc50va4garrpy096lcpv2qlbk3fj3g5xss8n
NarSize: 68449104
References: 306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26 67sgw1jgshmkq1848irrhn45490izz0x-svelte-language-server-0.16.9 6g9n96qf1yx139xklnmy3v4xhjvjgsji-nodejs-20.12.2
Deriver: 36z1kaapllnm5lpdf1zbnm8shh3ikq25-svelte-language-server-0.16.9.drv
Sig: cache.nixos.org-1:GR2SI1V0+yD9tqXN83BiCxLzcM78BTX19ZXUEl4ts4IoYTKkRiyLiqm+OarV/UMyljBRlQHO04qow/GD2nuZCA==
```

It seems to be different from the package on master.
