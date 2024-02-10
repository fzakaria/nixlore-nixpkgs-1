From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.polars: 0.19.12 -> 0.20.7
Date: Sat, 10 Feb 2024 14:15:04 +0000
Message-ID: <280132.c1937017825@nixpkgs.nixlore.dev>
In-Reply-To: <280132@nixpkgs.nixlore.dev>
References: <280132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280132#issuecomment-1937017825
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, I came to the realisation that polars is compiled with the nightly toolchain. (looking at the toolchain.toml file), and so the problem I'm hitting is with the rust compiler.
The only thing to do here is to try again when 1.76 hits master to see if this changes.
