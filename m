From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Mon, 04 Aug 2025 15:57:20 +0000
Message-ID: <405039.r3084795841@nixpkgs.nixlore.dev>
In-Reply-To: <405039@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#pullrequestreview-3084795841
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with `release.nix`, yet, but I think this is the right direction. Hopefully we can do the same for `ocamlPackages` eventually, too...

I'd like to understand the "removed packages" before we merge this, though.
