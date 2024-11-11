From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Mon, 11 Nov 2024 13:57:43 +0000
Message-ID: <354969.c2468243240@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#issuecomment-2468243240
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the last version of the branch (github:kaleocheng/nixpkgs/7112da4a342b16a81d6439c60a87fef4953f6a6e), it doesn't build anymore

It at least starts to build the `libggml_rocm.so` for your AMD card which is good!  and also you should still be able to build the CPU one with `services.ollama.acceleration = false;`

I'll see if I can get an AMD device to debug the broken build.
