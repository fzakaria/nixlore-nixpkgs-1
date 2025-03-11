From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: init at 1.0.0
Date: Tue, 11 Mar 2025 17:49:46 +0000
Message-ID: <389030.rc1989845582@nixpkgs.nixlore.dev>
In-Reply-To: <389030.patch.c39f334e8682@nixpkgs.nixlore.dev>
References: <389030@nixpkgs.nixlore.dev> <389030.patch.c39f334e8682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389030#discussion_r1989845582
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mv $out/bin/spacetimedb-cli $out/bin/spacetime
> +  '';
> +
> +  meta = {
> +    description = "A full-featured relational database system that lets you run your application logic inside the database";
> +    homepage = "https://github.com/clockworklabs/SpacetimeDB";
> +    license = lib.licenses.bsl11;
> +    maintainers = with lib.maintainers; [ akotro ];

Can you add a `mainProgram`?
