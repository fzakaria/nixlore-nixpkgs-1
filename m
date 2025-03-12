From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Wed, 12 Mar 2025 20:34:31 +0000
Message-ID: <388807.c2719065497@nixpkgs.nixlore.dev>
In-Reply-To: <388807@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#issuecomment-2719065497
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through all packages that depend on `postgresql` or `libpq` and fixed builds where needed by adding pg_config. Was able to move some more packages to use `libpq` instead of `postgresql` as well.

The new pg_config seems to work just fine. All tests so far were native, x86_64-linux.
