From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-libpq: Use pkg-config instead of pg_config to find libpq
Date: Mon, 05 Feb 2024 14:01:31 +0000
Message-ID: <286370.r1862881169@nixpkgs.nixlore.dev>
In-Reply-To: <286370@nixpkgs.nixlore.dev>
References: <286370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286370#pullrequestreview-1862881169
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As this is a permanent override, I'd suggest moving this to `configuration-nix.nix`.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
