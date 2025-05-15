From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: fix cross
Date: Thu, 15 May 2025 06:18:46 +0000
Message-ID: <407238.c2882689649@nixpkgs.nixlore.dev>
In-Reply-To: <407238@nixpkgs.nixlore.dev>
References: <407238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407238#issuecomment-2882689649
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact you got "lucky" by cross-compiling for riscv, when I try to build for aarch64 I get a false-positive notification about a logic bug in mbedtls...
