From: "kesor" <kesor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Tue, 01 Jul 2025 10:19:58 +0000
Message-ID: <419604.c3023209673@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3023209673
X-GitHub-Login: kesor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> elf stripping needs to be disabled else the javascript code is removed from the bundle and we just get bun. So I added `dontStrip = true` to the old package derivation with `bun build`. This seems to work for me on `aarch64-linux`. Can someone confirm that?

Can confirm it works on `x86_64-linux` with the stripping disabled, I get actual opencode working instead of bun.
