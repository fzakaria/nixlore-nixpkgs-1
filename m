From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: drbd-utils
Date: Mon, 01 Jan 2024 22:26:31 +0000
Message-ID: <277921.c1873505506@nixpkgs.nixlore.dev>
In-Reply-To: <277921@nixpkgs.nixlore.dev>
References: <277921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277921#issuecomment-1873505506
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added 
```
ls -l configure
./configure --help
```
to the `preConfigure` variable and it returns this:
```shell=bash
-rwxr-xr-x 1 nixbld nixbld 238402 Dec 22 09:45 configure
/nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 116: ./configure: Permission denied
/nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

This also does not happen in a manual nix-shell interactive test.
