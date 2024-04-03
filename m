From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/technitium-dns-server: init module
Date: Wed, 03 Apr 2024 21:59:03 +0000
Message-ID: <298742.c2035674746@nixpkgs.nixlore.dev>
In-Reply-To: <298742@nixpkgs.nixlore.dev>
References: <298742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298742#issuecomment-2035674746
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, one of the checks is failing now. I assume that it's *not* an error on my end?

~~~
Binary cache nixpkgs-ci doesn't exist or it's private and you need a token: Start by visiting https://app.cachix.org/ and create a personal/cache auth token.

  To configure the token:

  a) Via environment variable:

  $ export CACHIX_AUTH_TOKEN=<token...>

  b) Via configuration file:

  $ cachix authtoken <token...>::error::Action failed with error: Error: The process '/home/runner/.nix-profile/bin/cachix' failed with exit code 1
~~~
