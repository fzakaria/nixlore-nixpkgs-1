From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh got broken by Nix 2.25 or 2.26
Date: Fri, 12 Sep 2025 14:45:12 +0000
Message-ID: <400784.c3285580646@nixpkgs.nixlore.dev>
In-Reply-To: <400784@nixpkgs.nixlore.dev>
References: <400784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400784#issuecomment-3285580646
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be related to https://github.com/NixOS/nix/pull/11058, but the confusing part is, that this PR is already present in Nix 2.24.0
