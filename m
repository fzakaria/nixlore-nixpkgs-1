From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Thu, 15 Aug 2024 14:51:19 +0000
Message-ID: <329860.rc1718515932@nixpkgs.nixlore.dev>
In-Reply-To: <329860.patch.2b9f773ad83a@nixpkgs.nixlore.dev>
References: <329860@nixpkgs.nixlore.dev> <329860.patch.2b9f773ad83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329860#discussion_r1718515932
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzdb/package.nix b/pkgs/by-name/fu/fuzzdb/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p $out/share/{fuzzdb,wordlists/fuzzdb}
> +    mv docs web-backdoors $out/share/fuzzdb
> +    mv */ $out/share/wordlists/fuzzdb
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A comprehensive collection of attack patterns and predictable resource names used for security testing and fuzzing application";

```suggestion
    description = "Comprehensive collection of attack patterns and predictable resource names used for security testing and fuzzing application";
```
