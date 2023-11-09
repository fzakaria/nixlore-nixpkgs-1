From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnome2: partially fix cross-compilation
Date: Thu, 09 Nov 2023 02:28:53 +0000
Message-ID: <266297.c1803066188@nixpkgs.nixlore.dev>
In-Reply-To: <266297@nixpkgs.nixlore.dev>
References: <266297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266297#issuecomment-1803066188
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome2.gconf` and `gnome2.libbonobo` fail with

```
libbonobo-aarch64-unknown-linux-gnu> /nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash: line 1: /nix/store/vx3pp1mlibbqxqfl57
k7ryi5qwigwcg1-ORBit2-aarch64-unknown-linux-gnu-2.14.19/bin/orbit-idl-2: cannot execute binary file: Exec format error
```

won't fix them
