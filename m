From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags
Date: Sun, 04 May 2025 17:05:56 +0000
Message-ID: <393458.c2849317289@nixpkgs.nixlore.dev>
In-Reply-To: <393458@nixpkgs.nixlore.dev>
References: <393458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393458#issuecomment-2849317289
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also related: #217206 - a migration to `env.NIX_CFLAGS_COMPILE` had already been done once, but I guess we'll need to enforce this.
