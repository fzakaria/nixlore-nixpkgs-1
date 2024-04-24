From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Wed, 24 Apr 2024 19:34:53 +0000
Message-ID: <298097.c2075698330@nixpkgs.nixlore.dev>
In-Reply-To: <298097@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#issuecomment-2075698330
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, apparently [QEMU is release-critical](https://github.com/NixOS/nixpkgs/blob/7e9344b1061854b7e3110775527d2a8526486c5e/pkgs/top-level/release.nix#L118) for x86_64-darwin, so we can't just mark it broken without blocking the channel.

@roberth @Enzime seems like you were involved in that — can you help here?
