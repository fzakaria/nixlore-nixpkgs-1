From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Fri, 17 Nov 2023 14:23:49 +0000
Message-ID: <267876.c1816523111@nixpkgs.nixlore.dev>
In-Reply-To: <267876@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#issuecomment-1816523111
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how this behaves with packages like rust-hypervisor-firmware, which was [broken by the fast_cross wrapper](https://github.com/NixOS/nixpkgs/pull/257345) because it uses a custom sysroot already.

Should be unchanged — unless separateDebugInfo is enabled, this should result in rustc being run with exactly the same flags as before, fastCross or not.
