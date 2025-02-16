From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: fix tests on aarch64-linux
Date: Sun, 16 Feb 2025 11:54:09 +0000
Message-ID: <377589.c2661396244@nixpkgs.nixlore.dev>
In-Reply-To: <377589@nixpkgs.nixlore.dev>
References: <377589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377589#issuecomment-2661396244
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so sure if that's the right way to go. There is a [build failure in staging-next](https://hydra.nixos.org/build/290045249), that can be solved by switching the linker on aarch64-linux. When I remove the full .config/cargo.toml building on x86_64-linux, aarch64-linux and cross aarch64-linux all works for me. I opened a PR (#382544), I'd be happy if you take a look. We can also patch the specific lines out, that may be better.
