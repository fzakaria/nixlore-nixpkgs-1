From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-gvm: init at 22.6.5
Date: Sun, 24 Nov 2024 19:34:59 +0000
Message-ID: <329501.c2496195353@nixpkgs.nixlore.dev>
In-Reply-To: <329501@nixpkgs.nixlore.dev>
References: <329501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329501#issuecomment-2496195353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a PostgreSQL extension. Can anyone explain why this was added as a standalone package, instead of in `pkgs/servers/sql/postgresql/ext/..` like all other postgresql extensions?

I wouldn't even know how to use it properly this way. It certainly can't be used with `postgresql.withPackages`, right?
