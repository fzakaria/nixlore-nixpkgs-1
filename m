From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Fri, 14 Mar 2025 07:35:20 +0000
Message-ID: <388807.c2723869446@nixpkgs.nixlore.dev>
In-Reply-To: <388807@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#issuecomment-2723869446
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can test that some of them run. I can't use the nixos suite, but if you can point me at one which has a fairly simple metric for whether it's spun up, I can configure a nixbsd vm to use it.

The following extensions have simple passthru tests that should be fairly easy to replicate and should hit C code at the same time:
- https://github.com/NixOS/nixpkgs/blob/b52f6f7fbe8ea56c0188a39aca740306110aa433/pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix#L29-L30
- https://github.com/NixOS/nixpkgs/blob/b52f6f7fbe8ea56c0188a39aca740306110aa433/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix#L55-L56
- https://github.com/NixOS/nixpkgs/blob/b52f6f7fbe8ea56c0188a39aca740306110aa433/pkgs/servers/sql/postgresql/ext/rum.nix#L37-L39
- https://github.com/NixOS/nixpkgs/blob/b52f6f7fbe8ea56c0188a39aca740306110aa433/pkgs/servers/sql/postgresql/ext/pgsodium.nix#L36-L44
- https://github.com/NixOS/nixpkgs/blob/b52f6f7fbe8ea56c0188a39aca740306110aa433/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix#L28-L40
