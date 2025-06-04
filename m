From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Wed, 04 Jun 2025 15:51:29 +0000
Message-ID: <303209.rc2126936798@nixpkgs.nixlore.dev>
In-Reply-To: <303209.rc1825949188@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.rc1825949188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r2126936798
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    pname = "terminusdb-swi-prolog";
> +    buildInputs = previousAttrs.buildInputs ++ [libjwt];
> +  })).override {
> +    extraPacks = map (dep-path: "'file://${dep-path}'") [
> +      finalAttrs.tus
> +      finalAttrs.jwt_io
> +    ];
> +  };

Done
