From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Wed, 13 Nov 2024 15:48:27 +0000
Message-ID: <355010.c2474003491@nixpkgs.nixlore.dev>
In-Reply-To: <355010@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#issuecomment-2474003491
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the current patch seems fine, the `name` of a derivation doesn't fail to evaluate if `meta.broken = true;`:

I don't understand what that means. I might have missed something, but I think the current approach in here, i.e. adding `plv8` to the postgresql test, will break this for the JIT variants. (After rebasing on my fix, ofc)
