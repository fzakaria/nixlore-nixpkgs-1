From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustup: 1.26.0 -> 1.27.1
Date: Sat, 10 Aug 2024 06:21:23 +0000
Message-ID: <332809.c2279653953@nixpkgs.nixlore.dev>
In-Reply-To: <332809@nixpkgs.nixlore.dev>
References: <332809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332809#issuecomment-2279653953
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected the build failure on x86_64-linux to https://github.com/rust-lang/rustup/pull/3340.
