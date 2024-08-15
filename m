From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Thu, 15 Aug 2024 14:51:09 +0000
Message-ID: <329860.rc1718515670@nixpkgs.nixlore.dev>
In-Reply-To: <329860.patch.2b9f773ad83a@nixpkgs.nixlore.dev>
References: <329860@nixpkgs.nixlore.dev> <329860.patch.2b9f773ad83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329860#discussion_r1718515670
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzdb/package.nix b/pkgs/by-name/fu/fuzzdb/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "A comprehensive collection of attack patterns and predictable resource names used for security testing and fuzzing application";
> +    homepage = "https://github.com/fuzzdb-project/fuzzdb";
> +    license = with lib.licenses; [ bsd3 ];
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    platforms = lib.platforms.all;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

```suggestion
```
Does not need to be explicitly set when from source
