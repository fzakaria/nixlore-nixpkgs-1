From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] python312Packages.datalad: 1.1.3 -> 1.1.5
Date: Sun, 12 Jan 2025 20:05:19 +0000
Message-ID: <373163.c2585898676@nixpkgs.nixlore.dev>
In-Reply-To: <373163@nixpkgs.nixlore.dev>
References: <373163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373163#issuecomment-2585898676
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash mismatch:

```
error: hash mismatch in fixed-output derivation '/nix/store/xlg4cnxyzqn9zaar99gm1jwfwjah02k8-source.drv':
        likely URL: https://github.com/datalad/datalad/archive/refs/tags/1.1.4.tar.gz
         specified: sha256-l3II9xebSq09He5e4GGGiGtfe6ERtIQD00eHKGx46WA=
            got:    sha256-sIWHBaqTJuKQHvh+L10PUehsmjRFl/holXzp0SMqr+k=
```
