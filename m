From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 12:15:22 +0000
Message-ID: <416177.c2980145318@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2980145318
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I've narrowed down the tests that crash with SIGSEGV on `x86_64-linux` (on my machine, at least) to `ops::tests::tcp_set_keepalive` and `ops::ipc::impl_::tests::ipc_serialization`.~~ My PC ran the check phase continuously with the `--lib` flag and those two tests skipped for ~10 hours and it didn't crash a single time.
