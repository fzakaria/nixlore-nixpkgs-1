From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeRustPlatform: hygenic splicing
Date: Wed, 26 Feb 2025 10:36:03 +0000
Message-ID: <384493.c2684573615@nixpkgs.nixlore.dev>
In-Reply-To: <384493@nixpkgs.nixlore.dev>
References: <384493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384493#issuecomment-2684573615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw. you can use `nix-build -A tests.rust-hooks` for testing. Maybe also add an additional regression test for cross compilation if you can spot something.
