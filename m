From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.7 -> 2.5.4
Date: Wed, 01 Jan 2025 15:37:32 +0000
Message-ID: <363684.c2567053638@nixpkgs.nixlore.dev>
In-Reply-To: <363684@nixpkgs.nixlore.dev>
References: <363684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363684#issuecomment-2567053638
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running this:

> `nix-build -E '(import <nixpkgs>{}).fetchurl { url = "mirror://gnu/libtool/libtool-2.5.4.tar.gz"; }'`

I get the same hash as in the PR.

And now the hash mismatch I got at first is suddenly gone, too...

What's going on there?
