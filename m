From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-libpq: Use pkg-config instead of pg_config to find libpq
Date: Wed, 07 Feb 2024 08:06:06 +0000
Message-ID: <286370.c1931484827@nixpkgs.nixlore.dev>
In-Reply-To: <286370@nixpkgs.nixlore.dev>
References: <286370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286370#issuecomment-1931484827
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As this is a permanent override, I'd suggest moving this to configuration-nix.nix.

Yes, that makes sense - done that way.
