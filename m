From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ruby-grpc:_Only_apply_the_GCC_14_patch_if_it?= =?utf-8?q?=E2=80=99s_not_upstream?=
Date: Wed, 15 Jan 2025 07:53:34 +0000
Message-ID: <368732.c2591864580@nixpkgs.nixlore.dev>
In-Reply-To: <368732@nixpkgs.nixlore.dev>
References: <368732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368732#issuecomment-2591864580
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on darwin:
> 
> ```
> /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:208:7: error: expected identifier or '('
>   208 | FILE    *fdopen(int, const char *) __DARWIN_ALIAS_STARTING(__MAC_10_6, __IPHONE_3_2, __DARWIN_EXTSN(fdopen));
>       |          ^
> ```

this is due to a vendored zlib and has nothing to do with this change-- please see my comment https://github.com/NixOS/nixpkgs/pull/368732#issuecomment-2591835598
