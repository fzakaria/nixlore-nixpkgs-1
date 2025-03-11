From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: init at 1.0.0
Date: Tue, 11 Mar 2025 17:55:24 +0000
Message-ID: <389030.rc1989854042@nixpkgs.nixlore.dev>
In-Reply-To: <389030.rc1989843888@nixpkgs.nixlore.dev>
References: <389030@nixpkgs.nixlore.dev> <389030.rc1989843888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389030#discussion_r1989854042
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  checkFlags = [
> +    # requires wasm32-unknown-unknown target
> +    "--skip=codegen"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/spacetimedb-cli $out/bin/spacetime

The [docs](https://spacetimedb.com/docs), as well as the cli binary itself mentions the name as `spacetime` so I though it would be appropriate. Let me know if not, I'd be happy to change it.
