From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop,electron: fix cross build
Date: Wed, 01 May 2024 08:47:06 +0000
Message-ID: <308196.c2088166316@nixpkgs.nixlore.dev>
In-Reply-To: <308196@nixpkgs.nixlore.dev>
References: <308196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308196#issuecomment-2088166316
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Found the error for electron finally in my logs:

```
FAILED: clang_x64_v8_arm64/obj/third_party/electron_node/deps/uv/libuv.a
rm -f clang_x64_v8_arm64/obj/third_party/electron_node/deps/uv/libuv.a && "/nix/store/fi0i80hv9wkfqp6xqhdw1sxsmi4fdysr-clang-wrapper-17.0.6/bin/llvm-ar" -T -r -c -s -D clang_x64_v8_arm64/obj/third_party/electron_node/deps/uv/libuv.a @"clang_x64_v8_arm64/obj/third_party/electron_node/deps/uv/libuv.a.rsp"
/bin/sh: /nix/store/fi0i80hv9wkfqp6xqhdw1sxsmi4fdysr-clang-wrapper-17.0.6/bin/llvm-ar: not found
```
