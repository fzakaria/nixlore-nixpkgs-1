From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-tools: init at 0.1.2
Date: Wed, 17 Apr 2024 18:33:11 +0000
Message-ID: <304836.rc1569298187@nixpkgs.nixlore.dev>
In-Reply-To: <304836.patch.5f085b48fb3a@nixpkgs.nixlore.dev>
References: <304836@nixpkgs.nixlore.dev> <304836.patch.5f085b48fb3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304836#discussion_r1569298187
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tools/package.nix b/pkgs/by-name/md/mdbook-tools/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256-fyFQXMmG4GtXxR2c8YMHTdpd12vMOmMUO9vpaNe0sUY=";
> +
> +  meta = {
> +    description = "A flexible CLI tool for organizing files and creating mdBooks";
> +    homepage = "https://github.com/mcmah309/mdbook-tools";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ mcmah309 ];

```suggestion
    maintainers = with lib.maintainers; [ ];
```

Why is this breaking?
