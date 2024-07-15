From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envision-unwrapped: 0-unstable-2024-06-25 -> 0-unstable-2024-07-03
Date: Mon, 15 Jul 2024 16:34:41 +0000
Message-ID: <327266.c2228924832@nixpkgs.nixlore.dev>
In-Reply-To: <327266@nixpkgs.nixlore.dev>
References: <327266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327266#issuecomment-2228924832
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while to figure out what was breaking. This is the `-unwrapped` package, so it needs to be tested with `nix run github:r-ryantm/nixpkgs/ef6a5b71eae8726f0b0429baa2fed7d97f8b2749#envision`.

It appears that prefixes have to be clean rebuilt every update.
