From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Sat, 15 Mar 2025 10:33:20 +0000
Message-ID: <388807.c2726426719@nixpkgs.nixlore.dev>
In-Reply-To: <388807@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#issuecomment-2726426719
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went through all packages that depend on `postgresql` or `libpq` and fixed builds where needed by adding pg_config. Was able to move some more packages to use `libpq` instead of `postgresql` as well.

Merged the additional commits to improve `libpq` usage in https://github.com/NixOS/nixpkgs/pull/389896 already.
