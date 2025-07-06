From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages.pg_config: fix paths
Date: Sun, 06 Jul 2025 15:57:24 +0000
Message-ID: <419486.c3042085020@nixpkgs.nixlore.dev>
In-Reply-To: <419486@nixpkgs.nixlore.dev>
References: <419486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419486#issuecomment-3042085020
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing `nix path-info --recursive --size --closure-size --human-readable $(nix-build -A postgresql)` on current `staging-next` and I'm not seeing this.
