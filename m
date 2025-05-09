From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Fri, 09 May 2025 14:46:48 +0000
Message-ID: <392710.rc2081844408@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2081269261@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2081269261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2081844408
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +          CREATE INDEX ON items USING vchordrq (embedding vector_l2_ops) WITH (options = $$
> +          residual_quantization = true
> +          [build.internal]
> +          lists = [4096]
> +          spherical_centroids = false
> +          $$);
> +        '';

Done, added some assertions, thanks! :)
