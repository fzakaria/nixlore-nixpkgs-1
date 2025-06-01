From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasistlos: keeps crashing, reloading and getting stuck on startup
Date: Sun, 01 Jun 2025 20:37:41 +0000
Message-ID: <412269.c2927860272@nixpkgs.nixlore.dev>
In-Reply-To: <412269@nixpkgs.nixlore.dev>
References: <412269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412269#issuecomment-2927860272
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be an issue with `libwebkit2gtk-4.1.so.0.17.7`.
I am getting `trap invalid opcode ip:7f95a648f999 sp:7ffefde3b500 error:0`.

But also `Failed to create shared memory: Too many open files` and `Failed to load plugin '/nix/store/zrqxjyaiyasamsa7dmbfdj63kj15xrya-gst-libav-1.26.0/lib/gstreamer-1.0/libgstlibav.so':`

See logs: https://gist.github.com/kwinz/5101d5e0b0ff5749b2a6d2aa949c86a8
