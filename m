From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Fri, 28 Feb 2025 19:35:56 +0000
Message-ID: <382957.c2691409527@nixpkgs.nixlore.dev>
In-Reply-To: <382957@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#issuecomment-2691409527
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To resolve this problem:
```(.text+0x131): undefined reference to `mi_new_aligned_nothrow'``` 
I added:
```RUSTFLAGS = "-C link-args=-lmimalloc";```.

BTW. Thanks for the detailed explanation. I genuinely appreciate the help. I learned a lot.
