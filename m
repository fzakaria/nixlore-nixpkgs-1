From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules: Add security.pki.caBundle option and make all services use it for CA bundles
Date: Fri, 28 Feb 2025 20:05:59 +0000
Message-ID: <352244.c2691458236@nixpkgs.nixlore.dev>
In-Reply-To: <352244@nixpkgs.nixlore.dev>
References: <352244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352244#issuecomment-2691458236
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gocd-agent` test is marked broken

`cryptpad` is also broken (see https://github.com/NixOS/nixpkgs/pull/372342)

otherwise, I ran `NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests."$testname"` for each of `gonic navidrome gocd-server postfix postfix-raise-smtpd-tls-security-level db-rest gitlab portunus radicle tandoor-recipes tandoor-recipes-script-name ocsinventory-agent parsedmarc uptime-kuma privoxy stunnel unbound hound transmission_3 transmission_4 dex-oidc nextcloud peertube sogo` and they all passed. That should be all the tests for the modules affected in this change.
