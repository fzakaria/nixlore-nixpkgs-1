From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.pgvecto-rs: fix cross build
Date: Sun, 09 Mar 2025 11:39:32 +0000
Message-ID: <387807.rc1986299563@nixpkgs.nixlore.dev>
In-Reply-To: <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
References: <387807@nixpkgs.nixlore.dev> <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387807#discussion_r1986299563
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -18,7 +19,7 @@ let
>    # Upstream only works with clang 16, so we're pinning it here to
>    # avoid future incompatibility.
>    # See https://docs.pgvecto.rs/developers/development.html#environment, step 4

Just realized this link is broken today.

```suggestion
  # See https://docs.vectorchord.ai/developers/development.html, step 2
```

There is another link a bit down, that could be adjusted as well.
