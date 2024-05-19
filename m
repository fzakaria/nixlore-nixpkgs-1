From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39.3 -> 2.40.1
Date: Sun, 19 May 2024 14:41:09 +0000
Message-ID: <309805.c2119260691@nixpkgs.nixlore.dev>
In-Reply-To: <309805@nixpkgs.nixlore.dev>
References: <309805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309805#issuecomment-2119260691
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man, [x86_64-darwin](https://hydra.nixos.org/build/260153523) sports yet another error:
```
libsmartcols/src/filter.c:194:14: error: call to undeclared function 'fmemopen'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
        fltr->src = fmemopen((void *) str, strlen(str), "r");
                    ^
```
(IIRC older macOS doesn't provide this function yet)
