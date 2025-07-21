From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 21 Jul 2025 13:01:36 +0000
Message-ID: <424368.c3096707772@nixpkgs.nixlore.dev>
In-Reply-To: <424368@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#issuecomment-3096707772
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting that this also fixes an inconsistency between the environment in the builder and `<pkg>.env`. `NIX_CFLAGS_COMPILE` was only set in the former, not the latter, before. This is now set in both.
